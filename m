From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.pymatgen: format with nixfmt
Date: Sat, 27 Apr 2024 00:17:04 +0000
Message-ID: <307094.patch.6ed283340429@nixpkgs.nixlore.dev>
In-Reply-To: <307094@nixpkgs.nixlore.dev>
References: <307094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307094/commits/6ed2833404297a1f3bee0d48f5d0df92c79b84f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatgen/default.nix       | 71 +++++++++----------
 1 file changed, 34 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index f667752779cd..59981da7e780 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -1,32 +1,33 @@
-{ lib
-, stdenv
-, ase
-, buildPythonPackage
-, cython
-, fetchFromGitHub
-, glibcLocales
-, joblib
-, matplotlib
-, monty
-, networkx
-, oldest-supported-numpy
-, palettable
-, pandas
-, plotly
-, pybtex
-, pydispatcher
-, pytest-xdist
-, pytestCheckHook
-, pythonOlder
-, requests
-, ruamel-yaml
-, scipy
-, seekpath
-, setuptools
-, spglib
-, sympy
-, tabulate
-, uncertainties
+{
+  lib,
+  stdenv,
+  ase,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  glibcLocales,
+  joblib,
+  matplotlib,
+  monty,
+  networkx,
+  oldest-supported-numpy,
+  palettable,
+  pandas,
+  plotly,
+  pybtex,
+  pydispatcher,
+  pytest-xdist,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  ruamel-yaml,
+  scipy,
+  seekpath,
+  setuptools,
+  spglib,
+  sympy,
+  tabulate,
+  uncertainties,
 }:
 
 buildPythonPackage rec {
@@ -39,13 +40,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "materialsproject";
     repo = "pymatgen";
-    rev= "refs/tags/v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-vjasWQgwjtoM/6Y1HwK1otMFejRWEj+YBxaIYDDSeeo=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [
     cython
@@ -105,9 +104,7 @@ buildPythonPackage rec {
     "test_unconverged"
   ];
 
-  pythonImportsCheck = [
-    "pymatgen"
-  ];
+  pythonImportsCheck = [ "pymatgen" ];
 
   meta = with lib; {
     description = "A robust materials analysis code that defines core object representations for structures and molecules";
@@ -115,6 +112,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/materialsproject/pymatgen/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
-    broken = stdenv.isDarwin;  # tests segfault. that's bad.
+    broken = stdenv.isDarwin; # tests segfault. that's bad.
   };
 }
