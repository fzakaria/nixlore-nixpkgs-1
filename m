From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.nbmerge: move to top-level attribute
Date: Fri, 05 Jul 2024 06:53:12 +0000
Message-ID: <324749.patch.befdba673017@nixpkgs.nixlore.dev>
In-Reply-To: <324749@nixpkgs.nixlore.dev>
References: <324749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324749/commits/befdba673017a553a9e7611fdaa157c46ef5906e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbmerge/package.nix           | 41 +++++++++++++++++
 .../nb/nbmerge/pytest-compatibility.patch     | 19 ++++++++
 .../python-modules/nbmerge/default.nix        | 44 -------------------
 .../nbmerge/pytest-compatibility.patch        | 19 --------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 6 files changed, 61 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/nb/nbmerge/package.nix
 create mode 100644 pkgs/by-name/nb/nbmerge/pytest-compatibility.patch
 delete mode 100644 pkgs/development/python-modules/nbmerge/default.nix
 delete mode 100644 pkgs/development/python-modules/nbmerge/pytest-compatibility.patch

diff --git a/pkgs/by-name/nb/nbmerge/package.nix b/pkgs/by-name/nb/nbmerge/package.nix
new file mode 100644
index 000000000000..b6dc642c9687
--- /dev/null
+++ b/pkgs/by-name/nb/nbmerge/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nbmerge";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbn";
+    repo = "nbmerge";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Uqs/SO/AculHCFYcbjW08kLQX5GSU/eAwkN2iy/vhLM=";
+  };
+
+  patches = [ ./pytest-compatibility.patch ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.nbformat ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  postCheck = ''
+    patchShebangs .
+    PATH=$PATH:$out/bin ./cli_tests.sh
+  '';
+
+  pythonImportsCheck = [ "nbmerge" ];
+
+  meta = {
+    description = "Tool to merge/concatenate Jupyter (IPython) notebooks";
+    inherit (src.meta) homepage;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "nbmerge";
+  };
+}
diff --git a/pkgs/by-name/nb/nbmerge/pytest-compatibility.patch b/pkgs/by-name/nb/nbmerge/pytest-compatibility.patch
new file mode 100644
index 000000000000..81ea4c4218f8
--- /dev/null
+++ b/pkgs/by-name/nb/nbmerge/pytest-compatibility.patch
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
diff --git a/pkgs/development/python-modules/nbmerge/default.nix b/pkgs/development/python-modules/nbmerge/default.nix
deleted file mode 100644
index c7445394aa9b..000000000000
--- a/pkgs/development/python-modules/nbmerge/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  nbformat,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "nbmerge";
-  version = "0.0.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jbn";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Uqs/SO/AculHCFYcbjW08kLQX5GSU/eAwkN2iy/vhLM=";
-  };
-
-  patches = [ ./pytest-compatibility.patch ];
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ nbformat ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  postCheck = ''
-    patchShebangs .
-    PATH=$PATH:$out/bin ./cli_tests.sh
-  '';
-
-  pythonImportsCheck = [ "nbmerge" ];
-
-  meta = {
-    description = "Tool to merge/concatenate Jupyter (IPython) notebooks";
-    inherit (src.meta) homepage;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    mainProgram = "nbmerge";
-  };
-}
diff --git a/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch b/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch
deleted file mode 100644
index 81ea4c4218f8..000000000000
--- a/pkgs/development/python-modules/nbmerge/pytest-compatibility.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/tests/test_merge.py b/tests/test_merge.py
-index 06ee559..9d7b1af 100644
---- a/tests/test_merge.py
-+++ b/tests/test_merge.py
-@@ -1,3 +1,4 @@
-+import io
- import os
- import sys
- import unittest
-@@ -21,8 +22,7 @@ def file_names_from(file_paths):
- 
- class TestMerge(unittest.TestCase):
-     def setUp(self):
--        if not hasattr(sys.stdout, "getvalue"):
--            self.fail("need to run in buffered mode")
-+        sys.stdout = io.StringIO()
- 
-     def _validate_merged_three(self, merged):
-         self.assertEqual(len(merged.cells), 6)
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2a126eec9987..1d539d225c4e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -308,6 +308,7 @@ mapAliases ({
   mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
   multi_key_dict = multi-key-dict; # added 2023-11-05
   mutmut = throw "mutmut has been promoted to a top-level attribute name: `pkgs.mutmut`"; # added 2022-10-02
+  nbmerge = throw "nbmerge has moved to pkgs.nbmerge"; # added 2024-07-05
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
   ninja-python = ninja; # add 2022-08-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fab3b99fce5..3626466423c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8790,8 +8790,6 @@ self: super: with self; {
 
   nbmake = callPackage ../development/python-modules/nbmake { };
 
-  nbmerge = callPackage ../development/python-modules/nbmerge { };
-
   nbsmoke = callPackage ../development/python-modules/nbsmoke { };
 
   nbsphinx = callPackage ../development/python-modules/nbsphinx { };
