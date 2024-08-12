From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libwacom: use finalAttrs style
Date: Mon, 12 Aug 2024 20:02:03 +0000
Message-ID: <334218.patch.16324f699aac@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/16324f699aacf14595fc9c40f9080de192d2fc10
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 281b23cfe1aa..e17601179e72 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -13,7 +13,7 @@
   valgrind,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libwacom";
   version = "2.12.2";
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "linuxwacom";
     repo = "libwacom";
-    rev = "libwacom-${version}";
+    rev = "libwacom-${finalAttrs.version}";
     hash = "sha256-dxnXh+O/8q8ShsPbpqvaBPNQR6lJBphBolYTmcJEF/0=";
   };
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ;
 
   mesonFlags = [
-    "-Dtests=${if doCheck then "enabled" else "disabled"}"
+    "-Dtests=${if finalAttrs.finalPackage.doCheck then "enabled" else "disabled"}"
     "--sysconfdir=/etc"
   ];
 
@@ -72,9 +72,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     platforms = platforms.linux;
     homepage = "https://linuxwacom.github.io/";
-    changelog = "https://github.com/linuxwacom/libwacom/blob/${src.rev}/NEWS";
+    changelog = "https://github.com/linuxwacom/libwacom/blob/${finalAttrs.src.rev}/NEWS";
     description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
     maintainers = teams.freedesktop.members;
     license = licenses.hpnd;
   };
-}
+})
