From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/96] python313Packages.pytest-golden: fix tests
Date: Wed, 05 Feb 2025 19:52:11 +0000
Message-ID: <379685.patch.e4269138c324@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/e4269138c324cad29e5d68bad3b17309cbb6f567
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-golden/default.nix    | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-golden/default.nix b/pkgs/development/python-modules/pytest-golden/default.nix
index bf2de36a148e..87855a7a1df7 100644
--- a/pkgs/development/python-modules/pytest-golden/default.nix
+++ b/pkgs/development/python-modules/pytest-golden/default.nix
@@ -3,11 +3,9 @@
   atomicwrites,
   buildPythonPackage,
   fetchFromGitHub,
-  #, hatchling
   ruamel-yaml,
   poetry-core,
   pytest,
-  pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
   testfixtures,
@@ -16,7 +14,7 @@
 buildPythonPackage rec {
   pname = "pytest-golden";
   version = "0.2.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -29,29 +27,26 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "poetry>=0.12" poetry-core \
-      --replace poetry.masonry.api poetry.core.masonry.api
+      --replace-fail "poetry>=0.12" poetry-core \
+      --replace-fail poetry.masonry.api poetry.core.masonry.api
   '';
 
   pythonRelaxDeps = [ "testfixtures" ];
 
-  nativeBuildInputs = [
+  build-system = [
     # hatchling used for > 0.2.2
     poetry-core
   ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     atomicwrites
     ruamel-yaml
     testfixtures
   ];
 
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pytest_golden" ];
 
