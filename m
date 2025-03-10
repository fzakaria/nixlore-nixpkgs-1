From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pflotran: fix parmetis support
Date: Mon, 10 Mar 2025 14:42:12 +0000
Message-ID: <388707.patch.712a19582c80@nixpkgs.nixlore.dev>
In-Reply-To: <388707@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707/commits/712a19582c80bbb71ea7c2099d524a8358f75c03
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflotran/package.nix | 29 +++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index 4feabaa3b2cc..cb3ed27e758f 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -14,6 +14,25 @@
   python3,
 }:
 
+let
+  /*
+    Upstream petsc has lots of fortran api change since 3.22.0
+    We will keep using older version until pflotran supports the latest petsc.
+    Pflotran also requires Parmetis support in Petsc to have actual parmetis support.
+  */
+  petsc_ =
+    (petsc.overrideAttrs rec {
+      version = "3.21.4";
+      src = fetchzip {
+        url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
+        hash = "sha256-l7v+ASBL9FLbBmBGTRWDwBihjwLe3uLz+GwXtn8u7e0=";
+      };
+    }).override
+      {
+        withMetis = true;
+        withParmetis = true;
+      };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "PFLOTRAN";
   version = "6.0.1";
@@ -30,15 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gfortran ];
 
   buildInputs = [
-    # upstream petsc has lots of fortran api change since 3.22.*
-    # will keep using old petsc-3.21.4 until pflotran support latest petsc
-    (petsc.overrideAttrs rec {
-      version = "3.21.4";
-      src = fetchzip {
-        url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
-        hash = "sha256-l7v+ASBL9FLbBmBGTRWDwBihjwLe3uLz+GwXtn8u7e0=";
-      };
-    })
+    petsc_
     blas
     lapack
     hdf5-fortran-mpi
