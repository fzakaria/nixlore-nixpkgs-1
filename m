From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openblas: internalize llvmPackages.openmp
Date: Mon, 03 Jun 2024 01:48:14 +0000
Message-ID: <316780.patch.8f29574c2194@nixpkgs.nixlore.dev>
In-Reply-To: <316780@nixpkgs.nixlore.dev>
References: <316780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316780/commits/8f29574c2194e480c4ec8e55be28dbb8935ea579
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                              | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 842bc3af9834..ab346e6c696e 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -30,7 +30,7 @@
 , octave
 , opencv
 , python3
-, openmp ? null
+, llvmPackages # for openmp
 }:
 
 let blas64_ = blas64; in
@@ -188,7 +188,7 @@ stdenv.mkDerivation rec {
     which
   ];
 
-  buildInputs = lib.optional (stdenv.cc.isClang && config.USE_OPENMP) openmp;
+  buildInputs = lib.optional (stdenv.cc.isClang && config.USE_OPENMP) llvmPackages.openmp;
 
   depsBuildBuild = [
     buildPackages.gfortran
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccdcb4a0051c..149bfb53292b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38118,9 +38118,7 @@ with pkgs;
 
   notus-scanner = with python3Packages; toPythonApplication notus-scanner;
 
-  openblas = callPackage ../development/libraries/science/math/openblas {
-    inherit (llvmPackages) openmp;
-  };
+  openblas = callPackage ../development/libraries/science/math/openblas { };
 
   # A version of OpenBLAS using 32-bit integers on all platforms for compatibility with
   # standard BLAS and LAPACK.
