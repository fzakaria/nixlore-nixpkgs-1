From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] adios2: add hasCmakeConfigModules test
Date: Fri, 06 Jun 2025 21:59:39 +0000
Message-ID: <414597.patch.2ba4effff346@nixpkgs.nixlore.dev>
In-Reply-To: <414597@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597/commits/2ba4effff346e50b277d530729ff34b48402ebbf
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 62897b5ffe31..97a65df547d3 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -24,6 +24,7 @@
   yaml-cpp,
   nlohmann_json,
   llvmPackages,
+  testers,
   pythonSupport ? false,
   withExamples ? false,
 }:
@@ -63,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      mpi
       bzip2
       c-blosc2
       (hdf5-mpi.override { inherit mpi; })
@@ -87,10 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
     # openmp required by zfp
     ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  propagatedBuildInputs = lib.optionals pythonSupport [
-    (python3Packages.mpi4py.override { inherit mpi; })
-    python3Packages.numpy
-  ];
+  propagatedBuildInputs =
+    [
+      mpi
+    ]
+    ++ lib.optionals pythonSupport [
+      (python3Packages.mpi4py.override { inherit mpi; })
+      python3Packages.numpy
+    ];
 
   cmakeFlags = [
     # adios2 builtin modules
@@ -159,6 +163,11 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytestCheckHook
   ];
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    moduleNames = [ "adios2" ];
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://adios2.readthedocs.io/en/latest/";
     description = "Adaptable Input/Output System version 2";
