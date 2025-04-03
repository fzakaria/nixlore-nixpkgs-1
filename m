From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamid: unbreak on gcc 14, modernize
Date: Thu, 03 Apr 2025 21:20:46 +0000
Message-ID: <395860.patch.f0efcd230bb5@nixpkgs.nixlore.dev>
In-Reply-To: <395860@nixpkgs.nixlore.dev>
References: <395860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395860/commits/f0efcd230bb5c5b906b1d2e85ef78bafbbe383f7
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamid/package.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ka/kamid/package.nix b/pkgs/by-name/ka/kamid/package.nix
index 0b8924270b05..ff185348afc8 100644
--- a/pkgs/by-name/ka/kamid/package.nix
+++ b/pkgs/by-name/ka/kamid/package.nix
@@ -1,20 +1,20 @@
 {
-  stdenv,
   lib,
+  stdenv,
+  fetchurl,
   pkg-config,
   libevent,
   libressl,
-  libbsd,
-  fetchurl,
   readline,
+  libbsd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kamid";
   version = "0.2";
 
   src = fetchurl {
-    url = "https://github.com/omar-polo/kamid/releases/download/${version}/${pname}-${version}.tar.gz";
+    url = "https://github.com/omar-polo/kamid/releases/download/${finalAttrs.version}/kamid-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-23LgcZ+R6wcUz1fZA+IbhyshfQOTyiFPZ+uKVwOh680=";
   };
 
@@ -29,13 +29,20 @@ stdenv.mkDerivation rec {
     libbsd
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # client.c:381:13: error: implicit declaration of function 'setgroups'; did you mean 'getgroups'?
+    "-Wno-error=implicit-function-declaration"
+    # ftp.c:1585:22: error: passing argument 1 of 'log_procinit' makes pointer from integer without a cast
+    "-Wno-error=int-conversion"
+  ];
+
   makeFlags = [ "AR:=$(AR)" ];
 
-  meta = with lib; {
+  meta = {
     description = "FREE, easy-to-use and portable implementation of a 9p file server daemon for UNIX-like systems";
     homepage = "https://kamid.omarpolo.com";
-    license = licenses.isc;
-    maintainers = with maintainers; [ heph2 ];
-    platforms = platforms.linux;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ heph2 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
