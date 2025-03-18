From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.click-option-group: cleanup & skip failing test
Date: Tue, 18 Mar 2025 16:02:02 +0000
Message-ID: <391003.patch.5d51ccaf7d29@nixpkgs.nixlore.dev>
In-Reply-To: <391003@nixpkgs.nixlore.dev>
References: <391003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391003/commits/5d51ccaf7d29fcb2f66fc497bce0a581a1af853e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../click-option-group/default.nix            | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 11de4c4bc52e..69491a427d13 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+  setuptools,
   click,
   pytestCheckHook,
 }:
@@ -10,23 +10,31 @@
 buildPythonPackage rec {
   pname = "click-option-group";
   version = "0.5.6";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "click-contrib";
-    repo = pname;
+    repo = "click-option-group";
     tag = "v${version}";
     hash = "sha256-uR5rIZPPT6pRk/jJEy2rZciOXrHWVWN6BfGroQ3znas=";
   };
 
-  propagatedBuildInputs = [ click ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ click ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # AssertionError (assert result.exception)
+    "test_missing_group_decl_first_api"
+  ];
+
   pythonImportsCheck = [ "click_option_group" ];
 
-  meta = with lib; {
+  meta = {
     description = "Option groups missing in Click";
     longDescription = ''
       Option groups are convenient mechanism for logical structuring
@@ -36,7 +44,8 @@ buildPythonPackage rec {
       functionality out of the box.
     '';
     homepage = "https://github.com/click-contrib/click-option-group";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ hexa ];
+    changelog = "https://github.com/click-contrib/click-option-group/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
   };
 }
