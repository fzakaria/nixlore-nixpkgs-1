From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] adios2: add optional mpiSupport
Date: Fri, 06 Jun 2025 21:59:40 +0000
Message-ID: <414597.patch.13c8c1e395ed@nixpkgs.nixlore.dev>
In-Reply-To: <414597@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597/commits/13c8c1e395ed529ea019779d29db5714c70a480f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 97a65df547d3..c9b0701bef8e 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -11,7 +11,7 @@
   mpi,
   bzip2,
   c-blosc2,
-  hdf5-mpi,
+  hdf5,
   libfabric,
   libpng,
   libsodium,
@@ -25,9 +25,19 @@
   nlohmann_json,
   llvmPackages,
   testers,
+  mpiSupport ? true,
   pythonSupport ? false,
   withExamples ? false,
 }:
+let
+  adios2Packages = {
+    hdf5 = hdf5.override {
+      inherit mpi mpiSupport;
+      cppSupport = !mpiSupport;
+    };
+    mpi4py = python3Packages.mpi4py.override { inherit mpi; };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   version = "2.10.2";
   pname = "adios2";
@@ -66,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       bzip2
       c-blosc2
-      (hdf5-mpi.override { inherit mpi; })
+      adios2Packages.hdf5
       libfabric
       libpng
       libsodium
@@ -88,19 +98,15 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   propagatedBuildInputs =
-    [
-      mpi
-    ]
-    ++ lib.optionals pythonSupport [
-      (python3Packages.mpi4py.override { inherit mpi; })
-      python3Packages.numpy
-    ];
+    lib.optional mpiSupport mpi
+    ++ lib.optional pythonSupport python3Packages.numpy
+    ++ lib.optional (mpiSupport && pythonSupport) adios2Packages.mpi4py;
 
   cmakeFlags = [
     # adios2 builtin modules
     (lib.cmakeBool "ADIOS2_USE_DataMan" true)
     (lib.cmakeBool "ADIOS2_USE_MHS" true)
-    (lib.cmakeBool "ADIOS2_USE_SST" true)
+    (lib.cmakeBool "ADIOS2_USE_SST" mpiSupport)
 
     # declare thirdparty dependencies explicitly
     (lib.cmakeBool "ADIOS2_USE_EXTERNAL_DEPENDENCIES" true)
@@ -113,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ADIOS2_USE_PNG" true)
     (lib.cmakeBool "ADIOS2_USE_CUDA" false)
     (lib.cmakeBool "ADIOS2_USE_Kokkos" false)
-    (lib.cmakeBool "ADIOS2_USE_MPI" true)
+    (lib.cmakeBool "ADIOS2_USE_MPI" mpiSupport)
     (lib.cmakeBool "ADIOS2_USE_DAOS" false)
     (lib.cmakeBool "ADIOS2_USE_DataSpaces" false)
     (lib.cmakeBool "ADIOS2_USE_ZeroMQ" true)
