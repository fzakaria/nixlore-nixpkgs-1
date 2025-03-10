From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 10 Mar 2025 14:42:13 +0000
Message-ID: <388707.patch.40bc904f5e99@nixpkgs.nixlore.dev>
In-Reply-To: <388707@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707/commits/40bc904f5e995143e07c1cf750d121ad05f4e48b
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflotran/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index cb3ed27e758f..b67c0955c1b0 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -20,7 +20,7 @@ let
     We will keep using older version until pflotran supports the latest petsc.
     Pflotran also requires Parmetis support in Petsc to have actual parmetis support.
   */
-  petsc_ =
+  petsc' =
     (petsc.overrideAttrs rec {
       version = "3.21.4";
       src = fetchzip {
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gfortran ];
 
   buildInputs = [
-    petsc_
+    petsc'
     blas
     lapack
     hdf5-fortran-mpi
