From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hiredis-vip: modernize
Date: Sat, 22 Feb 2025 13:58:45 +0000
Message-ID: <384251.patch.82b2f479240b@nixpkgs.nixlore.dev>
In-Reply-To: <384251@nixpkgs.nixlore.dev>
References: <384251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384251/commits/82b2f479240b418a9b1660a3845b087f110b527c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiredis-vip/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hi/hiredis-vip/package.nix b/pkgs/by-name/hi/hiredis-vip/package.nix
index 955abd4398e2..1d664000378c 100644
--- a/pkgs/by-name/hi/hiredis-vip/package.nix
+++ b/pkgs/by-name/hi/hiredis-vip/package.nix
@@ -1,21 +1,21 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hiredis-vip";
   version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "vipshop";
     repo = "hiredis-vip";
-    rev = version;
-    sha256 = "1z9zry635pxqv6d2cgk3dghb5qfpg9m7dz34ld4djw9b53hjr2z2";
+    tag = finalAttrs.version;
+    hash = "sha256-4oss4SgrcdlIo2T8dmp61+Gy4GtjPiaa2bjfMozPP/0=";
   };
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   # Function are declared after they are used in the file, this is error since gcc-14.
   #   command.c:1668:9: error: implicit declaration of function 'free' [-Wimplicit-function-declaration]
@@ -26,5 +26,4 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/vipshop/hiredis-vip";
     license = lib.licenses.bsd3;
   };
-
-}
+})
