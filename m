From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.fastbencode: format with nixfmt
Date: Sat, 11 May 2024 09:22:59 +0000
Message-ID: <310797.patch.019e635da19d@nixpkgs.nixlore.dev>
In-Reply-To: <310797@nixpkgs.nixlore.dev>
References: <310797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310797/commits/019e635da19d03c76eae871990d4377d38744eca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastbencode/default.nix    | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index 4ca8604ca132..92eb19e0a0ee 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, cython
-, fetchPypi
-, python
-, pythonOlder
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchPypi,
+  python,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "fastbencode";
   version = "0.3.1";
-  pyproject  =true;
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -19,17 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-X+DLfRc2iRr2HSreQM6UiUHUbpCLFvU4P1XxJ4SNoZc=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    cython
-  ];
+  nativeBuildInputs = [ cython ];
 
-  pythonImportsCheck = [
-    "fastbencode"
-  ];
+  pythonImportsCheck = [ "fastbencode" ];
 
   checkPhase = ''
     ${python.interpreter} -m unittest fastbencode.tests.test_suite
