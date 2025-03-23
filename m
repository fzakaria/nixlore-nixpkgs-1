From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] petsc: remove unnecssary configure flags
Date: Sun, 23 Mar 2025 13:59:45 +0000
Message-ID: <392392.patch.f00965dcff5f@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/f00965dcff5fd8557fc764cd8651b69574277659
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 35 +++++++------------------------
 1 file changed, 7 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index af8be7de0743..c58e18f00f92 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -122,37 +122,16 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-cxx=mpicxx"
       "--with-fc=mpif90"
     ]
-    ++ lib.optionals withMetis [
-      "--with-metis=1"
-      "--with-metis-dir=${metis}"
-    ]
-    ++ lib.optionals withParmetis [
-      "--with-parmetis=1"
-      "--with-parmetis-dir=${parmetis}"
-    ]
-    ++ lib.optionals withPtscotch [
-      "--with-ptscotch=1"
-      "--with-ptscotch-include=${lib.getDev scotch}/include"
-      "--with-ptscotch-lib=[-L${lib.getLib scotch}/lib,-lptscotch,-lptesmumps,-lptscotchparmetisv3,-lptscotcherr,-lesmumps,-lscotch,-lscotcherr]"
-    ]
-    ++ lib.optionals withScalapack [
-      "--with-scalapack=1"
-      "--with-scalapack-dir=${scalapack}"
-    ]
-    ++ lib.optionals withMumps [
-      "--with-mumps=1"
-      "--with-mumps-dir=${mumps_par}"
-    ]
+    ++ lib.optional withMetis "--with-metis=1"
+    ++ lib.optional withParmetis "--with-parmetis=1"
+    ++ lib.optional withPtscotch "--with-ptscotch=1"
+    ++ lib.optional withScalapack "--with-scalapack=1"
+    ++ lib.optional withMumps "--with-mumps=1"
     ++ lib.optionals withP4est [
       "--with-p4est=1"
-      "--with-zlib-include=${lib.getDev zlib}/include"
-      "--with-zlib-lib=[-L${lib.getLib zlib}/lib,-lz]"
-    ]
-    ++ lib.optionals withHdf5 [
-      "--with-hdf5=1"
-      "--with-hdf5-include=${lib.getDev hdf5-fortran-mpi}/include"
-      "--with-hdf5-lib=[-L${lib.getLib hdf5-fortran-mpi}/lib,-lhdf5]"
+      "--with-zlib=1"
     ]
+    ++ lib.optional withHdf5 "--with-hdf5=1"
     ++ lib.optionals petsc-optimized [
       "--with-debugging=0"
       "COPTFLAGS=-O3"
