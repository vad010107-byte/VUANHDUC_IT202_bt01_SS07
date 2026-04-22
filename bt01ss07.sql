-- Bản chất lỗi
-- = → cần 1 giá trị
-- Subquery → trả về nhiều giá trị
--  → xung đột → DB báo lỗi
SELECT *
FROM courses
WHERE price IN (
    SELECT price
    FROM courses
    WHERE instructor_id = 5
);
-- Dùng IN (chuẩn nhất cho bài này) So sánh với tập nhiều giá trị Hợp với yêu cầu “bằng một trong các giá của ông A” 