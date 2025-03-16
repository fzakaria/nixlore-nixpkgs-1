From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] superlu_dist: add openmp support
Date: Sun, 16 Mar 2025 08:43:38 +0000
Message-ID: <390328.patch.1ff0d1642e18@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328/commits/1ff0d1642e1893e59364be0e7f784cda47e84221
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu_dist/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 4c8ba96992a0..a2e5677ed2ef 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
+  llvmPackages,
   cmake,
   gfortran,
   blas,
@@ -13,6 +14,7 @@
   parmetis,
   withExamples ? false,
   fortranSupport ? stdenv.hostPlatform.isLinux,
+  enableOpenMP ? true,
   # Todo: ask for permission of unfree parmetis
   withParmetis ? false,
 }:
@@ -56,7 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   buildInputs =
-    [
+    lib.optionals (enableOpenMP && stdenv.cc.isClang) [
+      # cmake can not find mpi if openmp is placed after mpi
+      llvmPackages.openmp
+    ]
+    ++ [
       mpi
       lapack
     ]
@@ -70,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       (lib.cmakeBool "enable_examples" withExamples)
+      (lib.cmakeBool "enable_openmp" enableOpenMP)
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
       (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
       (lib.cmakeBool "XSDK_ENABLE_Fortran" fortranSupport)
