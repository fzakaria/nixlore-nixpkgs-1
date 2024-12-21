From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.librouteros: 3.3.1 -> 3.4.1
Date: Sat, 21 Dec 2024 20:47:03 +0000
Message-ID: <367209.patch.7885d2dc779f@nixpkgs.nixlore.dev>
In-Reply-To: <367209@nixpkgs.nixlore.dev>
References: <367209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367209/commits/7885d2dc779fca70a77766ccf653d7349137d861
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/luqasz/librouteros/blob/3.4.1/CHANGELOG.rst
---
 .../python-modules/librouteros/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/librouteros/default.nix b/pkgs/development/python-modules/librouteros/default.nix
index 069a353dd0b0..c7e6c331c836 100644
--- a/pkgs/development/python-modules/librouteros/default.nix
+++ b/pkgs/development/python-modules/librouteros/default.nix
@@ -2,8 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-asyncio,
   pytest-xdist,
-  pytest7CheckHook,
+  pytestCheckHook,
   pythonOlder,
   poetry-core,
   toml,
@@ -11,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "librouteros";
-  version = "3.3.1";
+  version = "3.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "luqasz";
     repo = "librouteros";
     rev = "refs/tags/${version}";
-    hash = "sha256-vwM7psrb+7ww+oAc3l7y1YkNzgLyxX2VvHbLxcqQypo=";
+    hash = "sha256-vN12LYqFOU7flD6bTFtGw5VhPJ238pZ0MStM3ljwDU4=";
   };
 
   build-system = [ poetry-core ];
@@ -28,8 +29,9 @@ buildPythonPackage rec {
   dependencies = [ toml ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-xdist
-    pytest7CheckHook
+    pytestCheckHook
   ];
 
   disabledTests = [
@@ -40,8 +42,6 @@ buildPythonPackage rec {
     "test_add_then_remove"
     "test_add_then_update"
     "test_generator_ditch"
-    # AttributeError: 'called_once_with' is not a valid assertion
-    "test_rawCmd_calls_writeSentence"
   ];
 
   pythonImportsCheck = [ "librouteros" ];
