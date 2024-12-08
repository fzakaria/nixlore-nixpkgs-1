From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/45] python312Packages.amberelectric: 1.1.1 -> 2.0.12
Date: Sun, 08 Dec 2024 16:08:16 +0000
Message-ID: <363268.patch.d1bf40992dc3@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/d1bf40992dc333f17ae1b029cfced4fb49f6393d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/madpilot/amberelectric.py/compare/1.1.1...2.0.12
---
 .../python-modules/amberelectric/default.nix  | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/amberelectric/default.nix b/pkgs/development/python-modules/amberelectric/default.nix
index 5253eef6c214..b8214fa5372b 100644
--- a/pkgs/development/python-modules/amberelectric/default.nix
+++ b/pkgs/development/python-modules/amberelectric/default.nix
@@ -1,31 +1,37 @@
 {
   lib,
+  aenum,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
-  setuptools,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "amberelectric";
-  version = "1.1.1";
+  version = "2.0.12";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gxpFKIrGHpwjPdF0nnyruwCYf3bhrubdtXNx2+wEiZU=";
+  src = fetchFromGitHub {
+    owner = "madpilot";
+    repo = "amberelectric.py";
+    tag = "v${version}";
+    hash = "sha256-HTelfgOucyQINz34hT3kGxhJf68pxKbiO3L54nt5New=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    aenum
     urllib3
+    pydantic
     python-dateutil
   ];
 
