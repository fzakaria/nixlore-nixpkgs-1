From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] superlu_dist: fix build failure on darwin platform
Date: Sun, 16 Mar 2025 08:43:37 +0000
Message-ID: <390328.patch.06c1631b6bf4@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328/commits/06c1631b6bf4c57c9a888ae6d0515b9919fca4d8
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu_dist/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 7507ecec7353..4c8ba96992a0 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   cmake,
   gfortran,
   blas,
@@ -11,6 +12,7 @@
   metis,
   parmetis,
   withExamples ? false,
+  fortranSupport ? stdenv.hostPlatform.isLinux,
   # Todo: ask for permission of unfree parmetis
   withParmetis ? false,
 }:
@@ -34,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./mc64ad_dist-stub.patch
+    (fetchurl {
+      url = "https://github.com/xiaoyeli/superlu_dist/commit/8ef3f7fda091529d7e7f16087864fee66c4834c9.patch";
+      hash = "sha256-kCSqojYKpk75m+FwhS0hXHSybm+GZzOYikePcf2U3Fw=";
+    })
   ];
 
   postPatch = ''
@@ -41,10 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "LargeDiag_MC64" "NOROWPERM"
   '';
 
-  nativeBuildInputs = [
-    cmake
-    gfortran
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals fortranSupport [
+      gfortran
+    ];
 
   buildInputs =
     [
@@ -63,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "enable_examples" withExamples)
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
       (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
-      (lib.cmakeBool "enable_fortran" true)
+      (lib.cmakeBool "XSDK_ENABLE_Fortran" fortranSupport)
       (lib.cmakeBool "TPL_ENABLE_INTERNAL_BLASLIB" false)
       (lib.cmakeBool "TPL_ENABLE_LAPACKLIB" true)
       (lib.cmakeBool "TPL_ENABLE_PARMETISLIB" withParmetis)
@@ -97,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
     ];
     description = "Library for the solution of large, sparse, nonsymmetric systems of linear equations";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
   };
 })
