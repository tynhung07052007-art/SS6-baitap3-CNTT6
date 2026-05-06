-- Thiết kế I/O & Luồng
-- Input: Bảng booking chứa các cột:
-- user_id (mã khách hàng)
-- booking_id (mã đơn đặt phòng)
-- status (trạng thái: CONFIRMED, CANCELLED, PENDING…)
-- Output: Danh sách user_id thỏa mãn:
-- Tổng số đơn đặt phòng ≥ 10
-- Số đơn bị hủy (status = 'CANCELLED') > 5
-- Logic luồng xử lý:
-- Gom nhóm dữ liệu theo user_id bằng GROUP BY.
-- Đếm tổng số đơn bằng COUNT(*).
-- Đếm riêng số đơn hủy bằng cách dùng SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END).
-- Ở đây CASE WHEN giúp lọc điều kiện ngay trong hàm tổng hợp.
-- Dùng HAVING để lọc nhóm thỏa mãn cả hai điều kiện.

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM booking
GROUP BY user_id
HAVING COUNT(*) >= 10
   AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
   
-- COUNT(*): Đếm tất cả đơn đặt phòng của khách hàng.
-- SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END): Chỉ cộng thêm 1 khi đơn có trạng thái hủy, nhờ đó ta có số lượng đơn hủy chính xác.
-- HAVING: Áp điều kiện lọc sau khi đã gom nhóm.