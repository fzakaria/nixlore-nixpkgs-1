From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] petsc: reorder inputs
Date: Sun, 23 Mar 2025 13:59:41 +0000
Message-ID: <392392.patch.762d3dfa72b1@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/762d3dfa72b17524f43b070bcf2c743a668fab8e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index d31359143af8..b1cbd689f197 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -2,16 +2,14 @@
   lib,
   stdenv,
   fetchzip,
-  gfortran,
   replaceVars,
-  python3,
-  python3Packages,
-  blas,
-  lapack,
-  zlib, # propagated by p4est but required by petsc
+  bash,
+  pkg-config,
+  gfortran,
   mpi, # generic mpi dependency
   mpiCheckPhaseHook,
-  bash,
+  python3,
+  python3Packages,
 
   # Build options
   petsc-optimized ? true,
@@ -33,14 +31,16 @@
   withP4est ? withFullDeps,
 
   # External libraries
+  blas,
+  lapack,
   hdf5-fortran-mpi,
   metis,
   parmetis,
   scotch,
   scalapack,
   mumps_par,
-  pkg-config,
   p4est,
+  zlib, # propagated by p4est but required by petsc
 }:
 assert withFullDeps -> withCommonDeps;
 
