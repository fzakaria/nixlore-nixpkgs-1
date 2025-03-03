From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] petsc: add setupHook to set PETSC_DIR env
Date: Mon, 03 Mar 2025 13:46:18 +0000
Message-ID: <386732.patch.77345dd2d506@nixpkgs.nixlore.dev>
In-Reply-To: <386732@nixpkgs.nixlore.dev>
References: <386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386732/commits/77345dd2d50607de1f92fe5b78356932890866c5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix    | 2 ++
 pkgs/by-name/pe/petsc/setup-hook.sh  | 1 +
 pkgs/by-name/pf/pflotran/package.nix | 5 -----
 3 files changed, 3 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/pe/petsc/setup-hook.sh

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index cec3dda54341..c8e7cf5fb780 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -179,6 +179,8 @@ stdenv.mkDerivation rec {
     inherit mpiSupport;
   };
 
+  setupHook = ./setup-hook.sh;
+
   meta = with lib; {
     description = "Portable Extensible Toolkit for Scientific computation";
     homepage = "https://petsc.org/release/";
diff --git a/pkgs/by-name/pe/petsc/setup-hook.sh b/pkgs/by-name/pe/petsc/setup-hook.sh
new file mode 100644
index 000000000000..4728b6cae777
--- /dev/null
+++ b/pkgs/by-name/pe/petsc/setup-hook.sh
@@ -0,0 +1 @@
+export PETSC_DIR=@out@
diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index 3d5303aca8d9..b0005ec52d50 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -54,11 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       --subst-var-by "HDF5_FORTRAN_INCLUDE" "${lib.getDev hdf5-fortran-mpi}/include"
   '';
 
-  configureFlags = [
-    "--with-petsc-dir=${petsc}"
-    "--with-petsc-arch=linux-gnu-c-release"
-  ];
-
   meta = with lib; {
     description = "Parallel, multi-physics simulation code for subsurface flow and transport";
     homepage = "https://pflotran.org/";
