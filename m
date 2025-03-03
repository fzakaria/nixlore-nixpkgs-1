From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pflotran: replace hdf5 with hdf5-fortran-mpi
Date: Mon, 03 Mar 2025 13:46:17 +0000
Message-ID: <386732.patch.dd6e89f2ecad@nixpkgs.nixlore.dev>
In-Reply-To: <386732@nixpkgs.nixlore.dev>
References: <386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386732/commits/dd6e89f2ecad21d1cf147c845451bba49bafdb92
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflotran/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index ec0fdf2d92e5..3d5303aca8d9 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -8,7 +8,7 @@
   blas,
   lapack,
   parmetis,
-  hdf5,
+  hdf5-fortran-mpi,
   mpiCheckPhaseHook,
   python3,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     petsc
     blas
     lapack
-    hdf5
+    hdf5-fortran-mpi
     parmetis
   ];
 
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   */
   preConfigure = ''
     substituteInPlace src/pflotran/makefile \
-      --subst-var-by "HDF5_FORTRAN_LIBS" "${lib.getLib hdf5}/lib" \
-      --subst-var-by "HDF5_FORTRAN_INCLUDE" "${lib.getDev hdf5}/include"
+      --subst-var-by "HDF5_FORTRAN_LIBS" "${lib.getLib hdf5-fortran-mpi}/lib" \
+      --subst-var-by "HDF5_FORTRAN_INCLUDE" "${lib.getDev hdf5-fortran-mpi}/include"
   '';
 
   configureFlags = [
