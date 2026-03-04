CREATE DATABASE DTM;
USE DTM;


CREATE TABLE abituriyent_2024 (
    ID INT,
    [F.I.SH] NVARCHAR(255),
    Ball FLOAT,
    [Yo'nalish] NVARCHAR(255),
    [Oliy ta'lim muassasasi] NVARCHAR(255),
    [Ta'lim tili] NVARCHAR(100),
    [Ta'lim shakli] NVARCHAR(100),
    Batafsil NVARCHAR(100),
    [TR class] NVARCHAR(100)
);


SELECT TOP 10 * FROM abituriyent_2024;


-- task 2
SELECT [TR Class], -- shows each status
COUNT(*) AS count, -- count rows in each group
ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM abituriyent_2024
GROUP BY [TR Class];


SELECT TOP 1 [Oliy ta'lim muassasasi], ROUND(AVG(Ball), 1) as avg_grant_ball
FROM abituriyent_2024 WHERE [TR class] = 'Grant'
GROUP BY [Oliy ta'lim muassasasi]
ORDER BY avg_grant_ball DESC;


SELECT TOP 1 [F.I.SH], [Yo'nalish], Ball
FROM abituriyent_2024 WHERE [TR class] = 'Yiqilgan'
ORDER BY Ball DESC;


SELECT [Ta'lim tili], COUNT(*) AS total,
SUM(CASE WHEN [TR class] = 'Grant' THEN 1 ELSE 0 END) AS grant_count,
ROUND(SUM(CASE WHEN [TR class] = 'Grant' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS grant_percentage
FROM abituriyent_2024
GROUP BY [Ta'lim tili]
ORDER BY grant_percentage DESC;