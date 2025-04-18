From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] R: get libc++ headers on Darwin from stdenv.cc.libcxx
Date: Fri, 18 Apr 2025 23:16:26 +0000
Message-ID: <399882.patch.d1a9ab99437d@nixpkgs.nixlore.dev>
In-Reply-To: <399882@nixpkgs.nixlore.dev>
References: <399882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399882/commits/d1a9ab99437d11f830e9a250d5ee93ff48a99165
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix   | 6 ++----
 pkgs/development/r-modules/generic-builder.nix | 3 +--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 2d0634cec567..23a5a45441f5 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -36,7 +36,6 @@
   Cocoa,
   Foundation,
   libobjc,
-  libcxx,
   tzdata,
   withRecommendedPackages ? true,
   enableStrictBarrier ? false,
@@ -120,7 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
       Cocoa
       Foundation
       libobjc
-      libcxx
     ];
   strictDeps = true;
 
@@ -173,8 +171,8 @@ stdenv.mkDerivation (finalAttrs: {
       --disable-R-framework
       --without-x
       OBJC="clang"
-      CPPFLAGS="-isystem ${lib.getDev libcxx}/include/c++/v1"
-      LDFLAGS="-L${lib.getLib libcxx}/lib"
+      CPPFLAGS="-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+      LDFLAGS="-L${lib.getLib stdenv.cc.libcxx}/lib"
     ''
     + ''
       )
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 99b5d8243027..bac4f53212b8 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   R,
-  libcxx,
   xvfb-run,
   util-linux,
   Cocoa,
@@ -38,7 +37,7 @@ stdenv.mkDerivation (
         libiconv
       ];
 
-    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
+    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
 
     enableParallelBuilding = true;
 
