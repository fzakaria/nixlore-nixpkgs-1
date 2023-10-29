From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.gradio{-client}: refactor to pytestCheckXfailHook
Date: Sun, 29 Oct 2023 14:21:55 +0000
Message-ID: <264175.patch.54895baf2b53@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/54895baf2b5351c01e790bf88f4dbb7d6183c021
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradio/client.nix          | 12 ++--
 .../gradio/conftest-skip-network-errors.py    | 57 -------------------
 .../python-modules/gradio/default.nix         | 11 ++--
 3 files changed, 13 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gradio/conftest-skip-network-errors.py

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index ce866a67b4cc..73cef9756359 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -17,7 +17,7 @@
 , typing-extensions
 , websockets
 # checkInputs
-, pytestCheckHook
+, pytestCheckXfailHook
 , pytest-asyncio
 , pydub
 , gradio
@@ -76,8 +76,8 @@ buildPythonPackage rec {
     websockets
   ];
 
-  nativeCheckInputs =[
-    pytestCheckHook
+  nativeCheckInputs = [
+    pytestCheckXfailHook
     pytest-asyncio
     pydub
     gradio'
@@ -86,10 +86,12 @@ buildPythonPackage rec {
     gradio' # ensuring we don't propagate this intermediate build
   ];
 
-  # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
+  pytestExtraXfailExceptions = [
+    "builtins:FileNotFoundError"
+  ];
+
   preCheck = ''
     export HOME=$TMPDIR
-    cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
   pytestFlagsArray = [
diff --git a/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py b/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py
deleted file mode 100644
index 4738de317552..000000000000
--- a/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py
+++ /dev/null
@@ -1,57 +0,0 @@
-# This is a pytest hook that skips tests that tries to access the network.
-# These tests will immediately fail, then get marked as "Expected fail" (xfail).
-
-from _pytest.runner import pytest_runtest_makereport as orig_pytest_runtest_makereport
-
-# We use BaseException to minimize the chance it gets caught and 'pass'ed
-class NixNetworkAccessDeniedError(BaseException):
-    pass
-
-def pytest_runtest_makereport(item, call):
-    """
-    Modifies test results after-the-fact. The function name is magic, see:
-    https://docs.pytest.org/en/7.1.x/reference/reference.html?highlight=pytest_runtest_makereport#std-hook-pytest_runtest_makereport
-    """
-
-    def iterate_exc_chain(exc: Exception):
-        """
-        Recurses through exception chain, yielding all exceptions
-        """
-        yield exc
-        if getattr(exc, "__context__", None) is not None:
-            yield from iterate_exc_chain(exc.__context__)
-        if getattr(exc, "__cause__", None) is not None:
-            yield from iterate_exc_chain(exc.__cause__)
-
-    tr = orig_pytest_runtest_makereport(item, call)
-    if call.excinfo is not None:
-        for exc in iterate_exc_chain(call.excinfo.value):
-            if isinstance(exc, NixNetworkAccessDeniedError):
-                tr.outcome, tr.wasxfail = 'skipped', "reason: Requires network access."
-            if isinstance(exc, FileNotFoundError):  # gradio specific
-                tr.outcome, tr.wasxfail = 'skipped', "reason: Pypi dist bad."
-    return tr
-
-# replace network access with exception
-
-def deny_network_access(*a, **kw):
-    raise NixNetworkAccessDeniedError
-
-import httpx
-import requests
-import socket
-import urllib
-import urllib3
-import websockets
-
-httpx.AsyncClient.get = deny_network_access
-httpx.AsyncClient.head = deny_network_access
-httpx.Request = deny_network_access
-requests.get = deny_network_access
-requests.head = deny_network_access
-requests.post = deny_network_access
-socket.socket.connect = deny_network_access
-urllib.request.Request = deny_network_access
-urllib.request.urlopen = deny_network_access
-urllib3.connection.HTTPSConnection._new_conn = deny_network_access
-websockets.connect = deny_network_access
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 5d051ef80ec2..d27a3fa87e1f 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -38,7 +38,7 @@
 , websockets
 
 # check
-, pytestCheckHook
+, pytestCheckXfailHook
 , boto3
 , ffmpeg
 , ipython
@@ -107,7 +107,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytestCheckXfailHook
     boto3
     ffmpeg
     ipython
@@ -121,11 +121,12 @@ buildPythonPackage rec {
     vega_datasets
   ];
 
-  # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
-  # We additionally xfail FileNotFoundError, since the gradio devs often fail to upload test assets to pypi.
+  pytestExtraXfailExceptions = [
+    "builtins:FileNotFoundError"
+  ];
+
   preCheck = ''
     export HOME=$TMPDIR
-    cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
   disabledTests = [
