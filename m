From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mkdocstrings: 0.27.0 -> 0.29.1
Date: Tue, 20 May 2025 09:28:56 +0000
Message-ID: <409009.patch.99daf2bb0add@nixpkgs.nixlore.dev>
In-Reply-To: <409009@nixpkgs.nixlore.dev>
References: <409009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409009/commits/99daf2bb0addc0b673618455da7284c3ef2eb398
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52f7508c527dcdf1a354992902dfa1c6f03d1620)
---
 .../python-modules/mkdocstrings/default.nix   | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocstrings/default.nix b/pkgs/development/python-modules/mkdocstrings/default.nix
index fe5471f0f9bf..6472e51bb9ed 100644
--- a/pkgs/development/python-modules/mkdocstrings/default.nix
+++ b/pkgs/development/python-modules/mkdocstrings/default.nix
@@ -12,21 +12,19 @@
   pymdown-extensions,
   pytestCheckHook,
   pythonOlder,
-  typing-extensions,
+  dirty-equals,
 }:
 
 buildPythonPackage rec {
   pname = "mkdocstrings";
-  version = "0.27.0";
+  version = "0.29.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "mkdocstrings";
     tag = version;
-    hash = "sha256-L86aFq1S7Hfp+1MHwliCSz0mfgAFD/5AHbeqL1aZ5XM=";
+    hash = "sha256-i3rGPKptsFD/IE4vGpWC0HTKoqAtjQ6gkVhZbfYn2bo=";
   };
 
   postPatch = ''
@@ -47,15 +45,18 @@ buildPythonPackage rec {
     ]
     ++ lib.optionals (pythonOlder "3.10") [
       importlib-metadata
-      typing-extensions
     ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    dirty-equals
+  ];
 
   pythonImportsCheck = [ "mkdocstrings" ];
 
   disabledTestPaths = [
     # Circular dependencies
+    "tests/test_api.py"
     "tests/test_extension.py"
   ];
 
@@ -64,13 +65,14 @@ buildPythonPackage rec {
     "test_disabling_plugin"
     # Circular dependency on mkdocstrings-python
     "test_extended_templates"
+    "test_nested_autodoc[ext_markdown0]"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Automatic documentation from sources for MkDocs";
     homepage = "https://github.com/mkdocstrings/mkdocstrings";
     changelog = "https://github.com/mkdocstrings/mkdocstrings/blob/${version}/CHANGELOG.md";
-    license = licenses.isc;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
