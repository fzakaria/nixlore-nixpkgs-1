From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] superlu_dist: use pkg-config to find LAPACK
Date: Thu, 17 Apr 2025 08:45:53 +0000
Message-ID: <399418.patch.f13a20e64503@nixpkgs.nixlore.dev>
In-Reply-To: <399418@nixpkgs.nixlore.dev>
References: <399418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399418/commits/f13a20e645033b35f2f5bf05d6be2e20d61bb499
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake in Nixpkgs may mistakenly detect BLAS or the Apple SDK
framework when locating the LAPACK directory.
This issue can be resolved by setting BLA_PREFER_PKGCONFIG=ON.
---
 pkgs/by-name/su/superlu_dist/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 79324369668c..2a92911d417f 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   llvmPackages,
   cmake,
+  pkg-config,
   gfortran,
   blas,
   lapack,
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       cmake
+      pkg-config
     ]
     ++ lib.optionals fortranSupport [
       gfortran
@@ -83,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
       (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
       (lib.cmakeBool "XSDK_ENABLE_Fortran" fortranSupport)
+      (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
       (lib.cmakeBool "TPL_ENABLE_INTERNAL_BLASLIB" false)
       (lib.cmakeBool "TPL_ENABLE_LAPACKLIB" true)
       (lib.cmakeBool "TPL_ENABLE_PARMETISLIB" withParmetis)
