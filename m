From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] python3Packages.fenics: don't use pythonPackages in dependencies
Date: Thu, 03 Apr 2025 15:24:57 +0000
Message-ID: <395785.patch.819a9eefa865@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/819a9eefa86556661345cd9515d9ad4c05179efd
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fenics/default.nix         | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index 15f4fc83b541..1d1f75366d61 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -5,20 +5,22 @@
   fetchpatch,
   blas,
   boost186,
+  buildPythonPackage,
   cmake,
   doxygen,
   eigen,
   hdf5,
+  isPy27,
   lapack,
   mpi,
   mpi4py,
   numpy,
   pkg-config,
+  pkgconfig,
   ply,
   pybind11,
   pytest,
   python,
-  pythonPackages,
   scotch,
   setuptools,
   six,
@@ -33,7 +35,7 @@
 let
   version = "2019.1.0";
 
-  dijitso = pythonPackages.buildPythonPackage {
+  dijitso = buildPythonPackage {
     pname = "dijitso";
     inherit version;
     src = fetchurl {
@@ -61,7 +63,7 @@ let
     };
   };
 
-  fiat = pythonPackages.buildPythonPackage {
+  fiat = buildPythonPackage {
     pname = "fiat";
     inherit version;
     src = fetchurl {
@@ -101,7 +103,7 @@ let
     };
   };
 
-  ufl = pythonPackages.buildPythonPackage {
+  ufl = buildPythonPackage {
     pname = "ufl";
     inherit version;
     src = fetchurl {
@@ -126,7 +128,7 @@ let
     };
   };
 
-  ffc = pythonPackages.buildPythonPackage {
+  ffc = buildPythonPackage {
     pname = "ffc";
     inherit version;
     src = fetchurl {
@@ -257,10 +259,10 @@ let
       license = lib.licenses.lgpl3;
     };
   };
-  python-dolfin = pythonPackages.buildPythonPackage rec {
+  python-dolfin = buildPythonPackage rec {
     pname = "dolfin";
     inherit version;
-    disabled = pythonPackages.isPy27;
+    disabled = isPy27;
     src = dolfin.src;
     sourceRoot = "${pname}-${version}/python";
     nativeBuildInputs = [
@@ -286,8 +288,8 @@ let
       mpi4py
       numpy
       ufl
-      pythonPackages.pkgconfig
-      pythonPackages.pybind11
+      pkgconfig
+      pybind11
     ];
     doCheck = false; # Tries to orte_ess_init and call ssh to localhost
     passthru.tests = {
