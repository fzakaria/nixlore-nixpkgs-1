From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.androguard: Remove mock dependency
Date: Wed, 16 Oct 2024 00:08:06 +0000
Message-ID: <348932.patch.15ce3382c52c@nixpkgs.nixlore.dev>
In-Reply-To: <348932@nixpkgs.nixlore.dev>
References: <348932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348932/commits/15ce3382c52ce32ad1c5909e0dd6df1be7a0e04f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/androguard/default.nix       |  2 --
 .../python-modules/androguard/fix-tests.patch   | 17 +++++++++++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index 567dce142208..2b465cfdbb0b 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -16,7 +16,6 @@
   pyqt5,
   pyperclip,
   pytestCheckHook,
-  mock,
   python-magic,
   qt5,
   # This is usually used as a library, and it'd be a shame to force the GUI
@@ -71,7 +70,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    mock
     pyperclip
     pyqt5
     python-magic
diff --git a/pkgs/development/python-modules/androguard/fix-tests.patch b/pkgs/development/python-modules/androguard/fix-tests.patch
index b971b46c6244..267f839eb91b 100644
--- a/pkgs/development/python-modules/androguard/fix-tests.patch
+++ b/pkgs/development/python-modules/androguard/fix-tests.patch
@@ -1,8 +1,21 @@
+diff --git a/tests/dataflow_test.py b/tests/dataflow_test.py
+index e9ac3cdb..edef8200 100644
+--- a/tests/dataflow_test.py
++++ b/tests/dataflow_test.py
+@@ -5,7 +5,7 @@ import sys
+ sys.path.append('.')
+ 
+ import collections
+-import mock
++from unittest import mock
+ import unittest
+ from androguard.decompiler.dad import dataflow
+ from androguard.decompiler.dad import graph
 diff --git a/tests/test_types.py b/tests/test_types.py
-index 127dfc20eb..f1c89f0712 100644
+index 127dfc20..f1c89f07 100644
 --- a/tests/test_types.py
 +++ b/tests/test_types.py
-@@ -182,7 +182,7 @@
+@@ -182,7 +182,7 @@ class TypesTest(unittest.TestCase):
              for i in filter(lambda x: 'const' in x.get_name(), method.get_instructions()):
                  i.show(0)
                  # ins should only have one literal
