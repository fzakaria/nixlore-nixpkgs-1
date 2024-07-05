From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.nbmerge: remove nose
Date: Fri, 05 Jul 2024 06:53:11 +0000
Message-ID: <324749.patch.e036b0ebbc31@nixpkgs.nixlore.dev>
In-Reply-To: <324749@nixpkgs.nixlore.dev>
References: <324749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324749/commits/e036b0ebbc31e011a545f24c85547df13b74d1d6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbmerge/default.nix        | 13 +++++--------
 .../nbmerge/pytest-compatibility.patch        | 19 +++++++++++++++++++
 2 files changed, 24 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/nbmerge/pytest-compatibility.patch

diff --git a/pkgs/development/python-modules/nbmerge/default.nix b/pkgs/development/python-modules/nbmerge/default.nix
index 5b825fa91a51..c7445394aa9b 100644
--- a/pkgs/development/python-modules/nbmerge/default.nix
+++ b/pkgs/development/python-modules/nbmerge/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   nbformat,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -19,20 +19,17 @@ buildPythonPackage rec {
     hash = "sha256-Uqs/SO/AculHCFYcbjW08kLQX5GSU/eAwkN2iy/vhLM=";
   };
 
+  patches = [ ./pytest-compatibility.patch ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [ nbformat ];
 
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [ pytestCheckHook ];
 
+  postCheck = ''
     patchShebangs .
-    nosetests -v
     PATH=$PATH:$out/bin ./cli_tests.sh
-
-    runHook postCheck
   '';
 
   pythonImportsCheck = [ "nbmerge" ];
diff --git a/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch b/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch
new file mode 100644
index 000000000000..81ea4c4218f8
--- /dev/null
+++ b/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch
@@ -0,0 +1,19 @@
+diff --git a/tests/test_merge.py b/tests/test_merge.py
+index 06ee559..9d7b1af 100644
+--- a/tests/test_merge.py
++++ b/tests/test_merge.py
+@@ -1,3 +1,4 @@
++import io
+ import os
+ import sys
+ import unittest
+@@ -21,8 +22,7 @@ def file_names_from(file_paths):
+ 
+ class TestMerge(unittest.TestCase):
+     def setUp(self):
+-        if not hasattr(sys.stdout, "getvalue"):
+-            self.fail("need to run in buffered mode")
++        sys.stdout = io.StringIO()
+ 
+     def _validate_merged_three(self, merged):
+         self.assertEqual(len(merged.cells), 6)
