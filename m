From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.androguard: fix 4.1.2
Date: Sat, 08 Feb 2025 04:20:09 +0000
Message-ID: <380276.patch.fb051bd15a05@nixpkgs.nixlore.dev>
In-Reply-To: <380276@nixpkgs.nixlore.dev>
References: <380276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380276/commits/fb051bd15a05d9502fc255dff87a752cdaa69422
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/androguard/default.nix     | 30 ++++++++++++-------
 .../drop-removed-networkx-formats.patch       | 14 ---------
 .../python-modules/androguard/fix-tests.patch | 26 ----------------
 3 files changed, 19 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch
 delete mode 100644 pkgs/development/python-modules/androguard/fix-tests.patch

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index 67303275d78c..f98f379c5fb7 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -2,19 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  future,
+  poetry-core,
+  apkinspector,
   networkx,
   pygments,
   lxml,
   colorama,
+  cryptography,
+  dataset,
+  frida-python,
+  loguru,
   matplotlib,
   asn1crypto,
   click,
+  mutf8,
+  pyyaml,
   pydot,
   ipython,
+  oscrypto,
   pyqt5,
-  pyperclip,
   pytestCheckHook,
   python-magic,
   qt5,
@@ -39,38 +45,40 @@ buildPythonPackage rec {
     sha256 = "sha256-rBoYqhkjDcLhv1VVlIt5Uj05MyBk+QbLD1aCjQkrmqw=";
   };
 
-  patches = [
-    ./drop-removed-networkx-formats.patch
-    ./fix-tests.patch
+  build-system = [
+    poetry-core
   ];
 
-  build-system = [ setuptools ];
-
   nativeBuildInputs = lib.optionals withGui [ qt5.wrapQtAppsHook ];
 
   dependencies =
     [
+      apkinspector
       asn1crypto
       click
       colorama
-      future
+      cryptography
+      dataset
+      frida-python
       ipython
+      loguru
       lxml
       matplotlib
+      mutf8
       networkx
+      oscrypto
       pydot
       pygments
+      pyyaml
     ]
     ++ networkx.optional-dependencies.default
     ++ networkx.optional-dependencies.extra
     ++ lib.optionals withGui [
       pyqt5
-      pyperclip
     ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    pyperclip
     pyqt5
     python-magic
   ];
diff --git a/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch b/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch
deleted file mode 100644
index 214fbaa2dafd..000000000000
--- a/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/androguard/cli/main.py b/androguard/cli/main.py
-index 13bc1d0ab7..a79b4fe5fa 100644
---- a/androguard/cli/main.py
-+++ b/androguard/cli/main.py
-@@ -110,9 +110,7 @@
- 
-     write_methods = dict(gml=_write_gml,
-                          gexf=nx.write_gexf,
--                         gpickle=nx.write_gpickle,
-                          graphml=nx.write_graphml,
--                         yaml=nx.write_yaml,
-                          net=nx.write_pajek,
-                          )
- 
diff --git a/pkgs/development/python-modules/androguard/fix-tests.patch b/pkgs/development/python-modules/androguard/fix-tests.patch
deleted file mode 100644
index 267f839eb91b..000000000000
--- a/pkgs/development/python-modules/androguard/fix-tests.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/tests/dataflow_test.py b/tests/dataflow_test.py
-index e9ac3cdb..edef8200 100644
---- a/tests/dataflow_test.py
-+++ b/tests/dataflow_test.py
-@@ -5,7 +5,7 @@ import sys
- sys.path.append('.')
- 
- import collections
--import mock
-+from unittest import mock
- import unittest
- from androguard.decompiler.dad import dataflow
- from androguard.decompiler.dad import graph
-diff --git a/tests/test_types.py b/tests/test_types.py
-index 127dfc20..f1c89f07 100644
---- a/tests/test_types.py
-+++ b/tests/test_types.py
-@@ -182,7 +182,7 @@ class TypesTest(unittest.TestCase):
-             for i in filter(lambda x: 'const' in x.get_name(), method.get_instructions()):
-                 i.show(0)
-                 # ins should only have one literal
--                self.assertEquals(len(i.get_literals()), 1)
-+                self.assertEqual(len(i.get_literals()), 1)
- 
-                 fmt, value = VALUES[method.full_name].pop(0)
-                 converted = format_value(i.get_literals()[0], i, fmt)
