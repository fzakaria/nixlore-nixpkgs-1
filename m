From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] petsc: add withFullDeps option
Date: Tue, 04 Feb 2025 20:11:36 +0000
Message-ID: <379406.patch.3389354ca5c3@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/3389354ca5c3f51eca33025f73eaf36aaa23ab31
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix  | 15 ++++++++-------
 pkgs/top-level/python-packages.nix |  2 ++
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 87009b8a8f91..9c6e64d6e409 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -13,25 +13,26 @@
   mpiSupport ? true,
   mpi, # generic mpi dependency
   mpiCheckPhaseHook,
-  petsc-withp4est ? false,
-  hdf5-support ? false,
+  petsc-withp4est ? withFullDeps,
+  hdf5-support ? withFullDeps,
   hdf5,
   metis,
-  withMetis ? false,
+  withMetis ? withFullDeps,
   parmetis,
-  withParmetis ? false,
+  withParmetis ? false, # parmetis is unfree and should be enabled manualy
   scotch,
-  withPtscotch ? false,
+  withPtscotch ? withFullDeps,
   scalapack,
-  withScalapack ? false,
+  withScalapack ? withFullDeps,
   mumps_par,
-  withMumps ? false,
+  withMumps ? withFullDeps,
   pkg-config,
   p4est,
   zlib, # propagated by p4est but required by petsc
   petsc-optimized ? false,
   petsc-scalar-type ? "real",
   petsc-precision ? "double",
+  withFullDeps ? false
 }:
 
 # This version of PETSc does not support a non-MPI p4est build
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85ddafd5b6fe..dbabff224391 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10346,6 +10346,8 @@ self: super: with self; {
     python3 = python;
     python3Packages = self;
     withPetsc4py = true;
+    withFullDeps = true;
+    petsc-optimized = true;
   });
 
   pex = callPackage ../development/python-modules/pex { };
