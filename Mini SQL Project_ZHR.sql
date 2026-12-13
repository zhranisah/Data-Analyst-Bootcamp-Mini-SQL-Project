--Mini Project SQL

--1. Analisis Produk
SELECT
  name,
  category,
  department,
  brand,
  retail_price
FROM bigquery-public-data.thelook_ecommerce.products
LIMIT 20;

--2. Identifikasi Produk Premium
SELECT
  name,
  category,
  brand,
  retail_price
FROM bigquery-public-data.thelook_ecommerce.products
WHERE retail_price > 100
ORDER BY retail_price DESC;

--3. Evaluasi Kategori Project
SELECT 
  category,
  COUNT (category) AS total_products
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY category
ORDER BY total_products DESC;

--4. Mengenal Pelanggan dan Pesanan
SELECT
  o.order_id,
  o.status,
  o.created_at,
  u.id AS user_id,
  u.first_name,
  u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
  ON o.user_id = u.id

--5. Analisis Penjualan Per Kategori
SELECT
  p.category,
  o.sale_price,
  SUM (sale_price) AS total_price
FROM bigquery-public-data.thelook_ecommerce.order_items o
INNER JOIN bigquery-public-data.thelook_ecommerce.products p
  ON p.category = o.total_price
GROUP BY category
ORDER BY total_price DESC



