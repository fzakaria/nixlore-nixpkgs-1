From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] petsc: override external math libraries in scope petscPackages
Date: Sun, 23 Mar 2025 13:59:49 +0000
Message-ID: <392392.patch.a11a1f196bbb@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/a11a1f196bbb9787065464785c9750a84c9c9720
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 58 ++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 0a2653f2dc5c..85e0853d9bf0 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  newScope,
   stdenv,
   fetchzip,
   replaceVars,
@@ -35,12 +36,12 @@
   # External libraries
   blas,
   lapack,
-  hdf5-fortran-mpi,
+  hdf5,
   metis,
   parmetis,
   scotch,
   scalapack,
-  mumps_par,
+  mumps,
   p4est,
   zlib, # propagated by p4est but required by petsc
 
@@ -50,7 +51,7 @@
 assert withFullDeps -> withCommonDeps;
 
 # This version of PETSc does not support a non-MPI p4est build
-assert withP4est -> (p4est.mpiSupport && mpiSupport && withZlib);
+assert withP4est -> (mpiSupport && withZlib);
 
 # Package parmetis depend on metis and mpi support
 assert withParmetis -> (withMetis && mpiSupport);
@@ -59,6 +60,34 @@ assert withPtscotch -> mpiSupport;
 assert withScalapack -> mpiSupport;
 assert withMumps -> withScalapack;
 
+let
+  petscPackages = lib.makeScope newScope (self: {
+    inherit
+      # global override options
+      mpiSupport
+      fortranSupport
+      pythonSupport
+      precision
+      ;
+    enableMpi = self.mpiSupport;
+
+    petscPackages = self;
+    # external libraries
+    mpi = self.callPackage mpi.override { };
+    blas = self.callPackage blas.override { };
+    lapack = self.callPackage lapack.override { };
+    hdf5 = self.callPackage hdf5.override {
+      fortran = gfortran;
+      cppSupport = !mpiSupport;
+    };
+    metis = self.callPackage metis.override { };
+    parmetis = self.callPackage parmetis.override { };
+    scotch = self.callPackage scotch.override { };
+    scalapack = self.callPackage scalapack.override { };
+    mumps = self.callPackage mumps.override { };
+    p4est = self.callPackage p4est.override { };
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "petsc";
   version = "3.22.4";
@@ -84,17 +113,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      blas
-      lapack
+      petscPackages.blas
+      petscPackages.lapack
     ]
-    ++ lib.optional withHdf5 hdf5-fortran-mpi
     ++ lib.optional withZlib zlib
-    ++ lib.optional withP4est p4est
-    ++ lib.optional withMetis metis
-    ++ lib.optional withParmetis parmetis
-    ++ lib.optional withPtscotch scotch
-    ++ lib.optional withScalapack scalapack
-    ++ lib.optional withMumps mumps_par;
+    ++ lib.optional withHdf5 petscPackages.hdf5
+    ++ lib.optional withP4est petscPackages.p4est
+    ++ lib.optional withMetis petscPackages.metis
+    ++ lib.optional withParmetis petscPackages.parmetis
+    ++ lib.optional withPtscotch petscPackages.scotch
+    ++ lib.optional withScalapack petscPackages.scalapack
+    ++ lib.optional withMumps petscPackages.mumps;
 
   propagatedBuildInputs = lib.optional pythonSupport python3Packages.numpy;
 
@@ -186,6 +215,11 @@ stdenv.mkDerivation (finalAttrs: {
       pythonSupport
       fortranSupport
       ;
+    petscPackages = petscPackages.overrideScope (
+      final: prev: {
+        petsc = finalAttrs.finalPackage;
+      }
+    );
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
       fullDeps = petsc.override {
         withFullDeps = true;
