From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.mirakuru: 2.5.3 -> 2.6.0
Date: Thu, 01 May 2025 18:29:58 +0000
Message-ID: <403386.patch.230fac9aa496@nixpkgs.nixlore.dev>
In-Reply-To: <403386@nixpkgs.nixlore.dev>
References: <403386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403386/commits/230fac9aa4961d922c7c29834fde4ad88f9bd85d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ClearcodeHQ/mirakuru/blob/v2.6.0/CHANGES.rst
---
 .../python-modules/mirakuru/default.nix       | 20 +++++++++----------
 .../python-modules/mirakuru/tmpdir.patch      | 19 ------------------
 2 files changed, 9 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mirakuru/tmpdir.patch

diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
index 573548da6825..85085c1e6ebc 100644
--- a/pkgs/development/python-modules/mirakuru/default.nix
+++ b/pkgs/development/python-modules/mirakuru/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pythonOlder,
   pytestCheckHook,
+  pytest-rerunfailures,
   setuptools,
   psutil,
   netcat,
@@ -14,8 +15,8 @@
 
 buildPythonPackage rec {
   pname = "mirakuru";
-  version = "2.5.3";
-  format = "pyproject";
+  version = "2.6.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -23,24 +24,21 @@ buildPythonPackage rec {
     owner = "ClearcodeHQ";
     repo = "mirakuru";
     tag = "v${version}";
-    hash = "sha256-blk4Oclb3+Cj3RH7BhzacfoPFDBIP/zgv4Ct7fawGnQ=";
+    hash = "sha256-R5prLIub2kVhsKRGWbZMf/v0U7oOBieoLiHwMRDEs0I=";
   };
 
-  patches = [
-    # https://github.com/ClearcodeHQ/mirakuru/pull/810
-    ./tmpdir.patch
-  ];
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ psutil ];
+  dependencies = [ psutil ];
 
   nativeCheckInputs = [
     netcat.nc
     ps
     python-daemon
+    pytest-rerunfailures
     pytestCheckHook
   ];
+
   pythonImportsCheck = [ "mirakuru" ];
 
   # Necessary for the tests to pass on Darwin with sandbox enabled.
@@ -61,7 +59,7 @@ buildPythonPackage rec {
     ];
 
   meta = with lib; {
-    homepage = "https://pypi.org/project/mirakuru";
+    homepage = "https://github.com/dbfixtures/mirakuru";
     description = "Process orchestration tool designed for functional and integration tests";
     changelog = "https://github.com/ClearcodeHQ/mirakuru/blob/v${version}/CHANGES.rst";
     license = licenses.lgpl3Plus;
diff --git a/pkgs/development/python-modules/mirakuru/tmpdir.patch b/pkgs/development/python-modules/mirakuru/tmpdir.patch
deleted file mode 100644
index 2fd6fcfd2741..000000000000
--- a/pkgs/development/python-modules/mirakuru/tmpdir.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/tests/executors/test_unixsocket_executor.py
-+++ b/tests/executors/test_unixsocket_executor.py
-@@ -4,6 +4,7 @@ Some of these tests run ``nc``: when running Debian, make sure the
- ``netcat-openbsd`` package is used, not ``netcat-traditional``.
- """
- 
-+import os
- import sys
- 
- import pytest
-@@ -12,7 +13,7 @@ from mirakuru import TimeoutExpired
- from mirakuru.unixsocket import UnixSocketExecutor
- from tests import TEST_SOCKET_SERVER_PATH
- 
--SOCKET_PATH = "/tmp/mirakuru.sock"
-+SOCKET_PATH = os.path.join(os.getenv("TMPDIR", "/tmp"), "mirakuru.sock")
- 
- SOCKET_SERVER_CMD = f"{sys.executable} {TEST_SOCKET_SERVER_PATH} {SOCKET_PATH}"
- 
