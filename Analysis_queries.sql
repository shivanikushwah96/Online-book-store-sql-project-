SELECT* FROM Books
SELECT * FROM Customers
SELECT* FROM Orders

--Basic Queries

--Retrieve all books in the "Fiction" genre
SELECT * FROM Books
WHERE Genre='Fiction';

--Find books published after the year 1950
SELECT * FROM BOOKS
WHERE Published_Year >1950;

--List all customers from the Canada
SELECT * FROM Customers
WHERE Country='CANADA';

--Show orders placed in November 2023
SELECT * FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

--Retrieve the total stock of books available
SELECT SUM(STOCK) AS TOTAL_STOCK FROM Books;

--Find the details of the most expensive book
SELECT  * FROM BOOKS 
WHERE Price=(SELECT MAX(PRICE) FROM BOOKS) ;

SELECT TOP 1 * FROM BOOKS
ORDER BY PRICE DESC 


--Show all customers who ordered more than 1 quantity of a book
SELECT * FROM ORDERS
WHERE Quantity >1;

SELECT C.NAME 
FROM Customers C
JOIN Orders O
ON C.Customer_ID=O.Customer_ID
WHERE O.Quantity>1;

--Retrieve all orders where the total amount exceeds $20
SELECT * FROM Orders
WHERE Total_Amount >20;

--List all genres available in the Books table
SELECT DISTINCT(GENRE)
FROM BOOKS;

--Find the book with the lowest stock
SELECT * FROM BOOKS 
WHERE STOCK= (SELECT MIN(STOCK) FROM Books);

--Calculate the total revenue generated from all orders
SELECT SUM(TOTAL_AMOUNT) AS REVENUE FROM ORDERS

--ADVANCE QUERIES 
--Retrieve the total number of books sold for each genre
SELECT B.GENRE,SUM(O.QUANTITY)
FROM Books B
JOIN 
ORDERS O
ON B.BOOK_ID= O.BOOK_ID 
GROUP BY B.Genre;

--Find the average price of books in the "Fantasy" genre
SELECT  AVG(PRICE) as Avgoffantasy
FROM BOOKS
WHERE GENRE='Fantasy';

--List customers who have placed at least 2 orders
SELECT C.NAME, COUNT(O.Order_ID) AS ORDERCOUNT
FROM Customers C
JOIN 
ORDERS O
ON C.Customer_ID=O.Customer_ID
GROUP BY C.Customer_ID,C.NAME
HAVING COUNT(O.Order_ID)>=2;

SELECT CUSTOMER_ID, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS
GROUP BY Customer_ID
HAVING COUNT(ORDER_ID) >=2;

--Find the most frequently ordered book
SELECT Book_ID,COUNT(Order_ID)AS ORDER_COUNT
FROM Orders
GROUP BY Book_ID
ORDER BY ORDER_COUNT DESC

--Show the top 3 most expensive books of 'Fantasy' Genre 
SELECT TOP 3 * FROM BOOKS
WHERE GENRE='FANTASY'
ORDER BY PRICE DESC

--Retrieve the total quantity of books sold by each author
SELECT B.AUTHOR, SUM(O.QUANTITY) AS TOTALBOOKSSOLD
FROM BOOKS B
JOIN ORDERS O
ON B.Book_ID= O.Book_ID
GROUP BY B.Author

--List the cities where customers who spent over $30 are located
SELECT  DISTINCT (C.CITY) ,O.TOTAL_AMOUNT 
FROM CUSTOMERS C
JOIN ORDERS O 
ON C.CUSTOMER_ID=O.ORDER_ID 
WHERE O.Total_Amount>30

--Find the customer who spent the most on orders
SELECT TOP 1 C.NAME, SUM(O.TOTAL_AMOUNT) AS TOTAL_SPENT
FROM Customers C
JOIN 
Orders O
ON C.Customer_ID=O.Customer_ID
GROUP BY C.NAME
ORDER BY TOTAL_SPENT DESC

-- Calculate the stock remaining after fulfilling all order
SELECT B.BOOK_ID, B.TITLE ,B.STOCK- COALESCE(SUM(O.QUANTITY),0) AS LEFT_STOCK
FROM BOOKS B
LEFT JOIN
ORDERS O
ON B.Book_ID=O.Book_ID
GROUP BY B.Book_ID,B.TITLE,B.STOCK;

--List of Top 5 selling books
Select TOP 5 B.BOOK_ID,B.TITLE ,SUM (O.Quantity) AS TOTAL_BOOKS
FROM BOOKS B
JOIN ORDERS O
ON B.BOOK_ID = O.Book_ID
GROUP BY B.Title,B.Book_ID
ORDER BY TOTAL_BOOKS DESC ;

-- Best performing genre 
SELECT TOP 1  B.GENRE ,COUNT(O.Order_ID) AS TOTAL_ORDERS
FROM BOOKS B
JOIN ORDERS O 
ON B.BOOK_ID= O.BOOK_ID
GROUP BY B.Genre
ORDER BY TOTAL_ORDERS DESC;

--Books never ordered
SELECT B.TITLE, O.ORDER_ID
FROM BOOKS B
LEFT JOIN ORDERS O
ON B.Book_ID=O.Book_ID
WHERE O.Order_ID IS NULL;

--Books currently out of stock
SELECT BOOK_ID, TITLE
FROM Books
WHERE STOCK=0;

--Orders by country
SELECT C.COUNTRY,(O.QUANTITY) AS TOTAL_ORDER
FROM Customers C
JOIN ORDERS O
ON C.Customer_ID= O.Customer_ID
GROUP BY C.Country
ORDER BY TOTAL_ORDER DESC

SELECT C.Country, COUNT(O.Order_ID) AS Total_Orders
FROM CUSTOMERS C
JOIN ORDERS O ON C.Customer_ID = O.Customer_ID
GROUP BY C.Country
ORDER BY Total_Orders DESC;