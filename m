From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyflick: 0.0.2 -> 1.1.2
Date: Thu, 02 Jan 2025 21:26:29 +0000
Message-ID: <370382.patch.0675fe18c7fa@nixpkgs.nixlore.dev>
In-Reply-To: <370382@nixpkgs.nixlore.dev>
References: <370382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370382/commits/0675fe18c7fa266f32b71ccc36e17bf08d9f07a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ZephireNZ/PyFlick/releases/tag/v1.1.2
---
 .../python-modules/pyflick/default.nix        | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyflick/default.nix b/pkgs/development/python-modules/pyflick/default.nix
index f9f7f084e0be..4b11027d55f0 100644
--- a/pkgs/development/python-modules/pyflick/default.nix
+++ b/pkgs/development/python-modules/pyflick/default.nix
@@ -1,27 +1,36 @@
 {
   lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
   aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  json-api-doc,
   python-dateutil,
+  setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  pname = "pyflick";
-  version = "0.0.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pname = "py-flick";
+  version = "1.1.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    pname = "PyFlick";
-    inherit version;
-    sha256 = "705c82d8caedfff19117c8859cc1b4f56e15ab8dbc0d64d63b79d8634007897f";
+  src = fetchFromGitHub {
+    owner = "ZephireNZ";
+    repo = "PyFlick";
+    tag = "v${version}";
+    hash = "sha256-Csm5gXMIGEhHgzN/7sO/1iM/wZklI2Jc0C69tgYWxnQ=";
   };
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [ "aiohttp" ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
     aiohttp
+    json-api-doc
     python-dateutil
   ];
 
@@ -33,10 +42,11 @@ buildPythonPackage rec {
     "pyflick.authentication"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python API For Flick Electric in New Zealand";
     homepage = "https://github.com/ZephireNZ/PyFlick";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    changelog = "https://github.com/ZephireNZ/PyFlick/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
