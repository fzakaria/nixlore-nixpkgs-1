From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] petsc: add standalone metis support
Date: Tue, 04 Feb 2025 20:11:32 +0000
Message-ID: <379406.patch.602e8d527b32@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/602e8d527b3277770acc30bcc6801f2889a1f07b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index c83df800ca11..6ad696a539cf 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -14,6 +14,7 @@
   hdf5-support ? false,
   hdf5,
   metis,
+  withMetis ? false,
   parmetis,
   withParmetis ? false,
   pkg-config,
@@ -27,6 +28,9 @@
 # This version of PETSc does not support a non-MPI p4est build
 assert petsc-withp4est -> p4est.mpiSupport;
 
+# Package parmetis depend on metis and mpi support
+assert withParmetis -> (withMetis && mpiSupport);
+
 stdenv.mkDerivation rec {
   pname = "petsc";
   version = "3.21.4";
@@ -49,10 +53,8 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional hdf5-support hdf5
     ++ lib.optional petsc-withp4est p4est
-    ++ lib.optionals withParmetis [
-      metis
-      parmetis
-    ];
+    ++ lib.optional withMetis metis
+    ++ lib.optional withParmetis parmetis;
 
   postPatch =
     ''
@@ -76,9 +78,11 @@ stdenv.mkDerivation rec {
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
