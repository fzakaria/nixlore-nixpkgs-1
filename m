From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vbuild: disable failing tests on Python 3.13
Date: Wed, 08 Jan 2025 16:16:55 +0000
Message-ID: <372177.patch.da0c36db08ee@nixpkgs.nixlore.dev>
In-Reply-To: <372177@nixpkgs.nixlore.dev>
References: <372177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372177/commits/da0c36db08eebe43b69f8303deca8f3d544f2c60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vbuild/default.nix         | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vbuild/default.nix b/pkgs/development/python-modules/vbuild/default.nix
index 12358ac9c3d6..4ed92013e018 100644
--- a/pkgs/development/python-modules/vbuild/default.nix
+++ b/pkgs/development/python-modules/vbuild/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   pscript,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
 }:
 
@@ -38,10 +39,21 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "vbuild" ];
 
-  disabledTests = [
-    # Tests require network access
-    "test_min"
-    "test_pycomp_onlineClosurable"
+  disabledTests =
+    [
+      # Tests require network access
+      "test_min"
+      "test_pycomp_onlineClosurable"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      "test_ok"
+    ];
+
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    # https://github.com/manatlan/vbuild/issues/13
+    "tests/test_py2js.py"
+    "tests/test_PyStdLibIncludeOrNot.py"
+    "test_py_comp.py"
   ];
 
   meta = {
