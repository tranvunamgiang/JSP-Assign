-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th10 16, 2025 lúc 03:30 PM
-- Phiên bản máy phục vụ: 10.4.27-MariaDB
-- Phiên bản PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `nft_sql`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nfts`
--

CREATE TABLE `nfts` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` text NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` varchar(255) NOT NULL,
  `category_id` varchar(255) NOT NULL,
  `owner_address` varchar(255) NOT NULL,
  `status` enum('OnSell','NotForSale','Sold') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `nfts`
--

INSERT INTO `nfts` (`id`, `name`, `description`, `image`, `price`, `created_at`, `created_by`, `category_id`, `owner_address`, `status`) VALUES
(3, 'BTC', 'Bitcoin (symbol: BTC, XBT, ) is a cryptocurrency, invented by an anonymous individual or organization using the name Satoshi Nakamoto as open source software since 2009.', 'https://media.istockphoto.com/id/879153690/vi/anh/bitcoin-tr%C3%AAn-b%E1%BB%81-m%E1%BA%B7t-%C3%A1nh-s%C3%A1ng-c%C3%B4ng-ngh%E1%BB%87-led.jpg?s=612x612&w=0&k=20&c=g5UzmrV2m_OpQYk_2tB6Z-AdZTm4F-ZBeV6qmVnBjzU=', '4', '2025-10-15 17:00:00', 'Nghĩa', 'Coin', '0xDeaDbeefdEAdbeefdEadbEEFdeadbeEFdEAdBeef', 'OnSell'),
(4, 'BNB', 'BNB is the native cryptocurrency of the Binance ecosystem, originally launched on Ethereum (as ERC-20) and later moved to Binance Chain (BEP-2) and BNB Smart Chain (BEP-20).', 'https://m.media-amazon.com/images/I/61d65G+qtgL._UF1000,1000_QL80_.jpg', '0', '2025-10-15 17:00:00', 'Chang Zhao', 'Coin', '0x399485896t567y', 'OnSell'),
(5, 'Dog Coin', 'Dogecoin (ký hiệu: DOGE) là một loại tiền điện tử mã nguồn mở, ra mắt vào tháng 12/2013 bởi Billy Markus và Jackson Palmer như một “meme coin” — tức là được tạo ra với ý định hài hước, lấy cảm hứng từ meme internet “Doge”.', 'https://upload.wikimedia.org/wikipedia/vi/d/d0/Dogecoin_Logo.png', '0', '2025-10-15 17:00:00', 'Markus và Jackson Palmer', 'Coin', '0x399485896t567y', 'OnSell');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `nfts`
--
ALTER TABLE `nfts`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `nfts`
--
ALTER TABLE `nfts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
