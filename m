From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pot: 0.9.4 -> 0.9.5
Date: Wed, 20 Nov 2024 15:11:02 +0000
Message-ID: <357577.patch.a96246bf59ec@nixpkgs.nixlore.dev>
In-Reply-To: <357577@nixpkgs.nixlore.dev>
References: <357577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357577/commits/a96246bf59ec10c11cb3568d52f4c3bde12dd090
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pot/default.nix            | 33 +++++++++++--------
 ...acy_numpy_printoptions_for_numpy_1.x.patch | 17 ++++++++++
 2 files changed, 37 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/pot/disable_legacy_numpy_printoptions_for_numpy_1.x.patch

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 9d361a3ff11c..2842d5096f79 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -19,9 +19,12 @@
   torch,
 }:
 
+let
+  isNumpy_1 = lib.strings.versionOlder numpy.version "2.0";
+in
 buildPythonPackage rec {
   pname = "pot";
-  version = "0.9.4";
+  version = "0.9.5";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -30,9 +33,11 @@ buildPythonPackage rec {
     owner = "PythonOT";
     repo = "POT";
     rev = "refs/tags/${version}";
-    hash = "sha256-Yx9hjniXebn7ZZeqou0JEsn2Yf9hyJSu/acDlM4kCCI=";
+    hash = "sha256-sEK3uhZtjVJGEN1Gs8N0AMtiEOo9Kpn/zOSWUfGc/qE=";
   };
 
+  patches = lib.optionals isNumpy_1 ./disable_legacy_numpy_printoptions_for_numpy_1.x.patch;
+
   build-system = [
     setuptools
     cython
@@ -81,18 +86,20 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace " --cov-report= --cov=ot" "" \
-      --replace " --durations=20" "" \
-      --replace " --junit-xml=junit-results.xml" ""
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy>=2.0.0" "numpy"
+  postPatch =
+    ''
+      substituteInPlace setup.cfg \
+        --replace-fail " --cov-report= --cov=ot" "" \
+        --replace-fail " --durations=20" "" \
+        --replace-fail " --junit-xml=junit-results.xml" ""
 
-    # we don't need setup.py to find the macos sdk for us
-    sed -i '/sdk_path/d' setup.py
-  '';
+      # we don't need setup.py to find the macos sdk for us
+      sed -i '/sdk_path/d' setup.py
+    ''
+    + lib.optionalString isNumpy_1 ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "numpy>=2.0.0" "numpy"
+    '';
 
   # need to run the tests with the built package next to the test directory
   preCheck = ''
diff --git a/pkgs/development/python-modules/pot/disable_legacy_numpy_printoptions_for_numpy_1.x.patch b/pkgs/development/python-modules/pot/disable_legacy_numpy_printoptions_for_numpy_1.x.patch
new file mode 100644
index 000000000000..397e57d30369
--- /dev/null
+++ b/pkgs/development/python-modules/pot/disable_legacy_numpy_printoptions_for_numpy_1.x.patch
@@ -0,0 +1,17 @@
+diff --git a/test/conftest.py b/test/conftest.py
+index 732fb7e..cde5540 100644
+--- a/test/conftest.py
++++ b/test/conftest.py
+@@ -7,12 +7,6 @@
+ import functools
+ import os
+ import pytest
+-import numpy as np
+-from sys import platform
+-
+-# set numpy print options : TODO update tests when all release use modern numpy
+-if platform == "linux":
+-    np.set_printoptions(legacy="1.25")
+ 
+ from ot.backend import get_backend_list, jax, tf
+ 
