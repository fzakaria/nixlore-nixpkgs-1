From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qbittorrent-enhanced: add nox version
Date: Fri, 22 Nov 2024 09:56:48 +0000
Message-ID: <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
In-Reply-To: <358112@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112/commits/612f8258d728e8d5b13cc4416bbac7892d954563
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qb/qbittorrent-enhanced/package.nix       | 44 +++++--------------
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 12 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index ab78f36dae91..82fd6dcc9527 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -1,17 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, boost
-, libtorrent-rasterbar
-, openssl
-, qt6
-, zlib
+{
+  lib,
+  fetchFromGitHub,
+  qbittorrent,
+  guiSupport ? true,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "qbittorrent-enhanced";
+(qbittorrent.override { inherit guiSupport; }).overrideAttrs (old: rec {
+  pname = "qbittorrent-enhanced" + lib.optionalString (!guiSupport) "-nox";
   version = "5.0.2.10";
 
   src = fetchFromGitHub {
@@ -21,29 +16,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-9RCG530zWQ+qzP0Y+y69NFlBWVA8GT29dY8aC1cvq7o=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    openssl.dev
-    boost
-    zlib
-    libtorrent-rasterbar
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
-  ];
-
-  meta = {
+  meta = old.meta // {
     description = "Unofficial enhanced version of qBittorrent, a BitTorrent client";
     homepage = "https://github.com/c0re100/qBittorrent-Enhanced-Edition";
-    changelog = "https://github.com/c0re100/qBittorrent-Enhanced-Edition/blob/${src.rev}/Changelog";
-    license = with lib.licenses; [ gpl2Only gpl3Only ];
+    changelog = "https://github.com/c0re100/qBittorrent-Enhanced-Edition/blob/release-${version}/Changelog";
     maintainers = with lib.maintainers; [ ByteSudoer ];
-    mainProgram = "qBittorrent-enhanced";
-    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3aa1e178d9e..add2f1bdcb2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15462,6 +15462,8 @@ with pkgs;
   };
   qbittorrent-nox = qbittorrent.override { guiSupport = false; };
 
+  qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
+
   qcad = libsForQt5.callPackage ../applications/misc/qcad { };
 
   qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
