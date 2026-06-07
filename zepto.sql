use zepto;
select *from zepto_v2;
ALTER TABLE zepto_v2 
ADD COLUMN sku_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY;   

-- count of rows
select count(*) from zepto;
-- null values

SELECT * FROM zepto_v2
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

-- different product categories
SELECT DISTINCT category
FROM zepto_v2
ORDER BY category;

SELECT *
FROM zepto_v2;

-- products in stock vs out of stock
 SELECT outofstock,count(sku_id)
FROM zepto_v2
group by outofstock;

-- products with price = 0
SET SQL_SAFE_UPDATES = 0;  
 
select *from zepto_v2
where mrp=0 or discountedSellingPrice=0;

DELETE FROM zepto_v2
WHERE mrp = 0;

-- convert paise to rupees
update zepto_v2
set mrp=mrp/100,
discountedSellingPrice =discountedSellingPrice/100;

-- data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
select DISTINCT  name, mrp,discountpercent
from zepto_v2
order by discountpercent desc
limit 10;

-- Q2.What are the Products with High MRP but Out of Stock

SELECT DISTINCT name,mrp
FROM zepto_v2
WHERE outOfStock = TRUE and mrp > 200
ORDER BY mrp DESC;

-- Q3.Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto_v2
GROUP BY category;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

-- Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto;

-- Q8.What is the Total Inventory Weight Per Category 
SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;