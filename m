From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.orderedmultidict: refactor
Date: Sat, 18 May 2024 09:25:15 +0000
Message-ID: <312619.patch.28b24bce8ff4@nixpkgs.nixlore.dev>
In-Reply-To: <312619@nixpkgs.nixlore.dev>
References: <312619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312619/commits/28b24bce8ff40e0d7b03a26aafa1c51bdc1af4f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to pytestCheckHook
- add pythonImportsCheck
---
 .../orderedmultidict/default.nix              | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/orderedmultidict/default.nix b/pkgs/development/python-modules/orderedmultidict/default.nix
index fb7c4395e56c..abb6064db287 100644
--- a/pkgs/development/python-modules/orderedmultidict/default.nix
+++ b/pkgs/development/python-modules/orderedmultidict/default.nix
@@ -1,24 +1,44 @@
-{ lib, buildPythonPackage, fetchPypi, flake8, six, pythonOlder, importlib-metadata }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, six
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "orderedmultidict";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1bc2v0yflsxjyyjx4q9wqx0j3bvzcw9z87d5pz4iqac7bsxhn1q4";
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "gruns";
+    repo = "orderedmultidict";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ESuv/8p3DOlREDkem3B3uPh6pPMVetsiWb2ZoH7U+k4=";
   };
 
-  nativeCheckInputs = [ flake8 ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  propagatedBuildInputs = [ six ]
-    ++ lib.optionals (pythonOlder "3.8") [
-      importlib-metadata
-    ];
+  pythonImportsCheck = [
+    "orderedmultidict"
+  ];
 
   meta = with lib; {
-    description = "Ordered Multivalue Dictionary.";
+    description = "Module for ordered multivalue dictionaries";
     homepage = "https://github.com/gruns/orderedmultidict";
     license = licenses.publicDomain;
     maintainers = with maintainers; [ vanzef ];
