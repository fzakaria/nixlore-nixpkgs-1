From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python313Packages.deprecated: disable failing tests
Date: Fri, 08 Nov 2024 22:48:40 +0000
Message-ID: <354627.patch.024350e33914@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/024350e33914f18840790b7644b2c029fc57b915
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use the PEP517 builder.
---
 .../python-modules/deprecated/default.nix           | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index e32aab6be8a2..b8c57b379c00 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonAtLeast,
+  setuptools,
   wrapt,
   pytestCheckHook,
   sphinxHook,
@@ -10,7 +12,8 @@
 buildPythonPackage rec {
   pname = "deprecated";
   version = "1.2.14";
-  format = "setuptools";
+  pyproject = true;
+
   outputs = [
     "out"
     "doc"
@@ -23,12 +26,20 @@ buildPythonPackage rec {
     hash = "sha256-H5Gp2F/ChMeEH4fSYXIB34syDIzDymfN949ksJnS0k4=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ sphinxHook ];
 
   propagatedBuildInputs = [ wrapt ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [
+    # assertion text mismatch
+    "test_classic_deprecated_class_method__warns"
+    "test_sphinx_deprecated_class_method__warns"
+  ];
+
   pythonImportsCheck = [ "deprecated" ];
 
   meta = with lib; {
