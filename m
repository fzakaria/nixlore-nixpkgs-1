From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] petsc: change some inputs style from kebab-case to camelCase
Date: Sun, 23 Mar 2025 13:59:53 +0000
Message-ID: <392392.patch.bf1af1c732bb@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/bf1af1c732bb8d4381f15b2e352067f549c4f3b3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 40049cbeacbe..225beef79e6f 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -13,9 +13,9 @@
   python3Packages,
 
   # Build options
-  petsc-optimized ? true,
-  petsc-scalar-type ? "real",
-  petsc-precision ? "double",
+  debug ? false,
+  scalarType ? "real",
+  precision ? "double",
   mpiSupport ? true,
   fortranSupport ? true,
   pythonSupport ? false, # petsc python binding
@@ -161,8 +161,8 @@ stdenv.mkDerivation (finalAttrs: {
     [
       "--with-blas=1"
       "--with-lapack=1"
-      "--with-scalar-type=${petsc-scalar-type}"
-      "--with-precision=${petsc-precision}"
+      "--with-scalar-type=${scalarType}"
+      "--with-precision=${precision}"
       "--with-mpi=${if mpiSupport then "1" else "0"}"
     ]
     ++ lib.optionals mpiSupport [
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-cxx=mpicxx"
       "--with-fc=mpif90"
     ]
-    ++ lib.optionals petsc-optimized [
+    ++ lib.optionals (!debug) [
       "--with-debugging=0"
       "COPTFLAGS=-O3"
       "FOPTFLAGS=-O3"
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withFftw "--with-fftw=1"
     ++ lib.optional withSuitesparse "--with-suitesparse=1";
 
-  hardeningDisable = lib.optionals (!petsc-optimized) [
+  hardeningDisable = lib.optionals debug [
     "fortify"
     "fortify3"
   ];
