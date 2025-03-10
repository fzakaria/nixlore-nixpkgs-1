From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gklib/metis/parmetis: add openmp support
Date: Mon, 10 Mar 2025 14:29:29 +0000
Message-ID: <388704.patch.6374feef62df@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704/commits/6374feef62df7fc4f5a84e516dca31e3cf265871
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gk/gklib/package.nix    |  9 +++++++--
 pkgs/by-name/me/metis/package.nix    | 10 ++++------
 pkgs/by-name/pa/parmetis/package.nix |  4 +++-
 3 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
index 32bd1c132a64..e9ba0a50097c 100644
--- a/pkgs/by-name/gk/gklib/package.nix
+++ b/pkgs/by-name/gk/gklib/package.nix
@@ -3,14 +3,14 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  fetchpatch2,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation {
   pname = "gklib";
   # there is no released tag compatible of downstream metis 5.2.1
   # see https://github.com/KarypisLab/GKlib/issues/23
-  version = "0-unstable-2023-03-27";
+  version = "5.1.1-unstable-2023-03-27";
 
   src = fetchFromGitHub {
     owner = "KarypisLab";
@@ -23,8 +23,12 @@ stdenv.mkDerivation {
     cmake
   ];
 
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+
   cmakeFlags = [
+    (lib.cmakeBool "OPENMP" true)
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    # https://github.com/KarypisLab/GKlib/issues/11#issuecomment-1532597211
     (lib.cmakeBool "NO_X86" (!stdenv.hostPlatform.isx86))
     # force metis/parmetis to use a portable random number generator that will produce the same partitioning results on all systems
     (lib.cmakeBool "GKRAND" true)
@@ -35,5 +39,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/KarypisLab/GKlib";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ qbisi ];
   };
 }
diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index ad887827ff4d..7146e2376db7 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -5,6 +5,7 @@
   fetchpatch2,
   cmake,
   gklib,
+  llvmPackages,
   isILP64 ? false,
   precision ? "single",
 }:
@@ -33,19 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [
-    cmake
-  ];
+  nativeBuildInputs = [ cmake ];
 
-  buildInputs = [
-    gklib
-  ];
+  buildInputs = [ gklib ] ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
   preConfigure = ''
     make ${configFlags} config
   '';
 
   cmakeFlags = [
+    (lib.cmakeBool "OPENMP" true)
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
   ];
 
diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 96991da7678c..9da1c8b9d175 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -6,6 +6,7 @@
   gklib,
   metis,
   mpi,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation {
@@ -26,9 +27,10 @@ stdenv.mkDerivation {
     mpi
     metis
     gklib
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
   cmakeFlags = [
+    (lib.cmakeBool "OPENMP" true)
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
     (lib.cmakeFeature "CMAKE_C_COMPILER" "mpicc")
