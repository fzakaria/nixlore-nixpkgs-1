From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] petsc: add withZlib option
Date: Sun, 23 Mar 2025 13:59:46 +0000
Message-ID: <392392.patch.45b86ca411ab@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/45b86ca411ab8768af40fb23b45d46e5d4d0a024
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index c58e18f00f92..6498635fd568 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -24,6 +24,7 @@
   # External libraries options
   withHdf5 ? withCommonDeps,
   withMetis ? withCommonDeps,
+  withZlib ? withP4est,
   withScalapack ? withFullDeps,
   withParmetis ? withFullDeps, # parmetis is unfree
   withPtscotch ? withFullDeps,
@@ -48,7 +49,7 @@
 assert withFullDeps -> withCommonDeps;
 
 # This version of PETSc does not support a non-MPI p4est build
-assert withP4est -> (p4est.mpiSupport && mpiSupport);
+assert withP4est -> (p4est.mpiSupport && mpiSupport && withZlib);
 
 # Package parmetis depend on metis and mpi support
 assert withParmetis -> (withMetis && mpiSupport);
@@ -86,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       lapack
     ]
     ++ lib.optional withHdf5 hdf5-fortran-mpi
+    ++ lib.optional withZlib zlib
     ++ lib.optional withP4est p4est
     ++ lib.optional withMetis metis
     ++ lib.optional withParmetis parmetis
@@ -127,10 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withPtscotch "--with-ptscotch=1"
     ++ lib.optional withScalapack "--with-scalapack=1"
     ++ lib.optional withMumps "--with-mumps=1"
-    ++ lib.optionals withP4est [
-      "--with-p4est=1"
-      "--with-zlib=1"
-    ]
+    ++ lib.optional withP4est "--with-p4est=1"
+    ++ lib.optional withZlib "--with-zlib=1"
     ++ lib.optional withHdf5 "--with-hdf5=1"
     ++ lib.optionals petsc-optimized [
       "--with-debugging=0"
