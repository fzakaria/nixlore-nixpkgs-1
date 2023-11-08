From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/51] petsc: rename some optional dependency flags
Date: Wed, 08 Nov 2023 10:31:20 +0000
Message-ID: <266241.patch.291a201097ee@nixpkgs.nixlore.dev>
In-Reply-To: <266241@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241/commits/291a201097ee67aafd3157149ab29d4e6a049e8a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 14 +++++++-------
 pkgs/top-level/all-packages.nix   |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 9c6e64d6e409..82b0f396a992 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -13,8 +13,8 @@
   mpiSupport ? true,
   mpi, # generic mpi dependency
   mpiCheckPhaseHook,
-  petsc-withp4est ? withFullDeps,
-  hdf5-support ? withFullDeps,
+  withP4est ? withFullDeps,
+  withHdf5 ? withFullDeps,
   hdf5,
   metis,
   withMetis ? withFullDeps,
@@ -36,7 +36,7 @@
 }:
 
 # This version of PETSc does not support a non-MPI p4est build
-assert petsc-withp4est -> p4est.mpiSupport;
+assert withP4est -> (p4est.mpiSupport && mpiSupport);
 
 # Package parmetis depend on metis and mpi support
 assert withParmetis -> (withMetis && mpiSupport);
@@ -73,8 +73,8 @@ stdenv.mkDerivation rec {
       blas
       lapack
     ]
-    ++ lib.optional hdf5-support hdf5
-    ++ lib.optional petsc-withp4est p4est
+    ++ lib.optional withHdf5 hdf5
+    ++ lib.optional withP4est p4est
     ++ lib.optional withMetis metis
     ++ lib.optional withParmetis parmetis
     ++ lib.optional withPtscotch scotch
@@ -133,12 +133,12 @@ stdenv.mkDerivation rec {
       "--with-mumps=1"
       "--with-mumps-dir=${mumps_par}"
     ]
-    ++ lib.optionals petsc-withp4est [
+    ++ lib.optionals withP4est [
       "--with-p4est=1"
       "--with-zlib-include=${zlib.dev}/include"
       "--with-zlib-lib=[-L${zlib}/lib,-lz]"
     ]
-    ++ lib.optionals hdf5-support [
+    ++ lib.optionals withHdf5 [
       "--with-hdf5=1"
       "--with-hdf5-fortran-bindings=1"
       "--with-hdf5-include=${hdf5.dev}/include"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb3618d837a1..1144d59a2f83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17075,7 +17075,7 @@ with pkgs;
   ### SCIENCE/GEOLOGY
   pflotran = callPackage ../by-name/pf/pflotran/package.nix {
     petsc = petsc.override {
-      hdf5-support = true;
+      withHdf5 = true;
       hdf5 = hdf5-fortran-mpi;
       petsc-optimized = true;
     };
