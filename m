From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] petsc: reorder build options and external dependency
Date: Tue, 04 Feb 2025 20:11:39 +0000
Message-ID: <379406.patch.92dc787ceca4@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/92dc787ceca4c86d4df79e1d53caaa4e32a882f0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 32 ++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 552416df8ec2..9d5e412fad7b 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -7,32 +7,38 @@
   replaceVars,
   python3,
   python3Packages,
-  withPetsc4py ? false,
   blas,
   lapack,
-  mpiSupport ? true,
+  zlib, # propagated by p4est but required by petsc
   mpi, # generic mpi dependency
   mpiCheckPhaseHook,
-  withP4est ? withFullDeps,
+
+  # Build options
+  petsc-optimized ? false,
+  petsc-scalar-type ? "real",
+  petsc-precision ? "double",
+  mpiSupport ? true,
+  withPetsc4py ? false, # petsc python binding
+  withFullDeps ? false, # full External libraries support
+
+  # External libraries options
   withHdf5 ? withFullDeps,
+  withMetis ? withFullDeps,
+  withParmetis ? false, # parmetis is unfree and should be enabled manualy
+  withPtscotch ? withFullDeps,
+  withScalapack ? withFullDeps,
+  withMumps ? withFullDeps,
+  withP4est ? withFullDeps,
+
+  # External libraries
   hdf5,
   metis,
-  withMetis ? withFullDeps,
   parmetis,
-  withParmetis ? false, # parmetis is unfree and should be enabled manualy
   scotch,
-  withPtscotch ? withFullDeps,
   scalapack,
-  withScalapack ? withFullDeps,
   mumps_par,
-  withMumps ? withFullDeps,
   pkg-config,
   p4est,
-  zlib, # propagated by p4est but required by petsc
-  petsc-optimized ? false,
-  petsc-scalar-type ? "real",
-  petsc-precision ? "double",
-  withFullDeps ? false
 }:
 
 # This version of PETSc does not support a non-MPI p4est build
