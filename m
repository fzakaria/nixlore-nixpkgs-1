From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] petsc: add external package superlu_dist
Date: Sun, 20 Apr 2025 16:28:25 +0000
Message-ID: <400357.patch.352ee6c6cfb1@nixpkgs.nixlore.dev>
In-Reply-To: <400357@nixpkgs.nixlore.dev>
References: <400357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400357/commits/352ee6c6cfb1e2b2697523c170e84be2448ad70b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 8370e794681f..322def2b2fe5 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -36,6 +36,7 @@
   withHypre ? withCommonDeps && mpiSupport,
   withFftw ? withCommonDeps,
   withSuperLu ? withCommonDeps,
+  withSuperLuDist ? withCommonDeps && mpiSupport,
   withSuitesparse ? withCommonDeps,
 
   # External libraries
@@ -52,6 +53,7 @@
   hypre,
   fftw,
   superlu,
+  superlu_dist,
   suitesparse,
 
   # Used in passthru.tests
@@ -69,6 +71,7 @@ assert withPtscotch -> (mpiSupport && withZlib);
 assert withScalapack -> mpiSupport;
 assert (withMumps && mpiSupport) -> withScalapack;
 assert withHypre -> mpiSupport;
+assert withSuperLuDist -> mpiSupport;
 
 let
   petscPackages = lib.makeScope newScope (self: {
@@ -99,6 +102,7 @@ let
     hypre = self.callPackage hypre.override { };
     fftw = self.callPackage fftw.override { };
     superlu = self.callPackage superlu.override { };
+    superlu_dist = self.callPackage superlu_dist.override { };
     suitesparse = self.callPackage suitesparse.override { };
   });
 in
@@ -141,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withMumps petscPackages.mumps
     ++ lib.optional withHypre petscPackages.hypre
     ++ lib.optional withSuperLu petscPackages.superlu
+    ++ lib.optional withSuperLuDist petscPackages.superlu_dist
     ++ lib.optional withFftw petscPackages.fftw
     ++ lib.optional withSuitesparse petscPackages.suitesparse;
 
@@ -191,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withHdf5 "--with-hdf5=1"
     ++ lib.optional withHypre "--with-hypre=1"
     ++ lib.optional withSuperLu "--with-superlu=1"
+    ++ lib.optional withSuperLuDist "--with-superlu_dist=1"
     ++ lib.optional withFftw "--with-fftw=1"
     ++ lib.optional withSuitesparse "--with-suitesparse=1";
 
