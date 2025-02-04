From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] petsc: add standalone metis support
Date: Tue, 04 Feb 2025 12:36:21 +0000
Message-ID: <379332.patch.36f2012154fa@nixpkgs.nixlore.dev>
In-Reply-To: <379332@nixpkgs.nixlore.dev>
References: <379332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379332/commits/36f2012154fa72278d07a3f1f250f45d68d65fce
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index abba0ca6f6f8..0b49ea4c25c6 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -15,6 +15,7 @@
   hdf5-support ? false,
   hdf5,
   metis,
+  withMetis ? false,
   parmetis,
   withParmetis ? false,
   pkg-config,
@@ -28,6 +29,9 @@
 # This version of PETSc does not support a non-MPI p4est build
 assert petsc-withp4est -> p4est.mpiSupport;
 
+# Package parmetis depend on metis and mpi support
+assert withParmetis -> (withMetis && mpiSupport);
+
 stdenv.mkDerivation rec {
   pname = "petsc";
   version = "3.22.3";
@@ -58,10 +62,8 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional hdf5-support hdf5
     ++ lib.optional petsc-withp4est p4est
-    ++ lib.optionals withParmetis [
-      metis
-      parmetis
-    ];
+    ++ lib.optional withMetis metis
+    ++ lib.optional withParmetis parmetis;
 
   propagatedBuildInputs = lib.optional withPetsc4py python3.pkgs.numpy;
 
@@ -88,9 +90,11 @@ stdenv.mkDerivation rec {
       "--with-cxx=mpicxx"
       "--with-fc=mpif90"
     ]
-    ++ lib.optionals (mpiSupport && withParmetis) [
+    ++ lib.optionals withMetis [
       "--with-metis=1"
       "--with-metis-dir=${metis}"
+    ]
+    ++ lib.optionals withParmetis [
       "--with-parmetis=1"
       "--with-parmetis-dir=${parmetis}"
     ]
