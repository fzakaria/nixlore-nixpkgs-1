From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.twill: 3.2.3 -> 3.2.4
Date: Mon, 29 Apr 2024 14:44:15 +0000
Message-ID: <307768.patch.92f92fab5dba@nixpkgs.nixlore.dev>
In-Reply-To: <307768@nixpkgs.nixlore.dev>
References: <307768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307768/commits/92f92fab5dba8b69ca634a5130ad4e8ad377822d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/twill-tools/twill/releases/tag/v3.2.4
---
 .../python-modules/twill/default.nix          | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twill/default.nix b/pkgs/development/python-modules/twill/default.nix
index 0a1738ccb8c9..aa8f2babd137 100644
--- a/pkgs/development/python-modules/twill/default.nix
+++ b/pkgs/development/python-modules/twill/default.nix
@@ -6,25 +6,35 @@
 , pyparsing
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
+, quixote
 , setuptools
 }:
 
 buildPythonPackage rec {
   pname = "twill";
-  version = "3.2.3";
+  version = "3.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-m4jrxx7udWkRXzYS0Yfd14tKVHt8kGYPn2eTa4unOdc=";
+    hash = "sha256-YlZKvOGxLWwGh+MqCXf8tfruxLK60H73k1VQhGOSTc8=";
   };
 
+  pythonRelaxDeps = [
+    "lxml"
+  ];
+
   build-system = [
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   dependencies = [
     httpx
     lxml
@@ -33,6 +43,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    quixote
+  ];
+
+  disabledTestPaths = [
+    # pytidylib is abandoned
+    "tests/test_tidy.py"
   ];
 
   pythonImportsCheck = [
