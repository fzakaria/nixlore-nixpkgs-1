From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] petsc: 3.21.4 -> 3.22.4
Date: Mon, 03 Mar 2025 13:46:19 +0000
Message-ID: <386732.patch.bb479b3fe947@nixpkgs.nixlore.dev>
In-Reply-To: <386732@nixpkgs.nixlore.dev>
References: <386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386732/commits/bb479b3fe9471100877d644a0ba5cf1ad9a62fa0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix    |  4 ++--
 pkgs/by-name/pf/pflotran/package.nix | 11 ++++++++++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index c8e7cf5fb780..7ef8de6b4674 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -53,11 +53,11 @@ assert withMumps -> withScalapack;
 
 stdenv.mkDerivation rec {
   pname = "petsc";
-  version = "3.21.4";
+  version = "3.22.4";
 
   src = fetchzip {
     url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
-    hash = "sha256-l7v+ASBL9FLbBmBGTRWDwBihjwLe3uLz+GwXtn8u7e0=";
+    hash = "sha256-8WV1ylXytkhiNa7YpWSOIpSvzLCCjdVVe5SiGfhicas=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index b0005ec52d50..4feabaa3b2cc 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromBitbucket,
+  fetchzip,
   gfortran,
   mpi,
   petsc,
@@ -29,7 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gfortran ];
 
   buildInputs = [
-    petsc
+    # upstream petsc has lots of fortran api change since 3.22.*
+    # will keep using old petsc-3.21.4 until pflotran support latest petsc
+    (petsc.overrideAttrs rec {
+      version = "3.21.4";
+      src = fetchzip {
+        url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
+        hash = "sha256-l7v+ASBL9FLbBmBGTRWDwBihjwLe3uLz+GwXtn8u7e0=";
+      };
+    })
     blas
     lapack
     hdf5-fortran-mpi
