From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] adios2: build with catalyst support
Date: Fri, 06 Jun 2025 21:59:44 +0000
Message-ID: <414597.patch.cda68052152b@nixpkgs.nixlore.dev>
In-Reply-To: <414597@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597/commits/cda68052152b5cf88ad30c9a8628ca423cdd3a1b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 154df8be5a33..57a752309cea 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   python3Packages,
   mpi,
+  catalyst,
   bzip2,
   c-blosc2,
   hdf5,
@@ -37,6 +38,9 @@ let
       inherit mpi mpiSupport;
       cppSupport = !mpiSupport;
     };
+    catalyst = catalyst.override {
+      inherit mpi mpiSupport pythonSupport;
+    };
     mpi4py = python3Packages.mpi4py.override { inherit mpi; };
   };
 in
@@ -80,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       bzip2
       c-blosc2
+      adios2Packages.catalyst
       adios2Packages.hdf5
       libfabric
       libpng
@@ -95,7 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
       # Todo: add these optional dependencies in nixpkgs.
       # sz
       # mgard
-      # catalyst
     ]
     ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform ucx) ucx
     # openmp required by zfp
@@ -134,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ADIOS2_USE_Fortran" true)
     (lib.cmakeBool "ADIOS2_USE_UCX" (lib.meta.availableOn stdenv.hostPlatform ucx))
     (lib.cmakeBool "ADIOS2_USE_Sodium" true)
-    (lib.cmakeBool "ADIOS2_USE_Catalyst" false)
+    (lib.cmakeBool "ADIOS2_USE_Catalyst" true)
     (lib.cmakeBool "ADIOS2_USE_Campaign" true)
     (lib.cmakeBool "ADIOS2_USE_AWSSDK" false)
 
