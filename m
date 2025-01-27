From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python313Packages.pydevd: 3.0.3 -> 3.2.3
Date: Mon, 27 Jan 2025 09:04:15 +0000
Message-ID: <377253.patch.b95428152b99@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/b95428152b9988ecd3cf353f7576ced95604cef6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydevd/default.nix         | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
index 20264af54865..2de0d42c6755 100644
--- a/pkgs/development/python-modules/pydevd/default.nix
+++ b/pkgs/development/python-modules/pydevd/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  cython,
   setuptools,
   numpy,
   psutil,
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pydevd";
-  version = "3.0.3";
+  version = "3.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,17 +26,24 @@ buildPythonPackage rec {
     owner = "fabioz";
     repo = "PyDev.Debugger";
     rev = "pydev_debugger_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-aylmLN7lVUza2lt2K48rJsx3XatXPgPjcmPZ05raLX0=";
+    hash = "sha256-IJSy6BoQCHNo2YsnrHGXsEaWsLy5dq3jG6Jn4MgpgCg=";
   };
 
+  postPatch = ''
+    sed -i '/addopts/d' pytest.ini
+  '';
+
   __darwinAllowLocalNetworking = true;
 
-  build-system = [ setuptools ];
+  build-system = [
+    cython
+    setuptools
+  ];
 
   nativeCheckInputs = [
     numpy
     psutil
-    pytest-xdist
+    #pytest-xdist
     pytestCheckHook
     trio
     untangle
@@ -56,20 +64,10 @@ buildPythonPackage rec {
       # AssertionError: assert '/usr/bin/' == '/usr/bin'
       # https://github.com/fabioz/PyDev.Debugger/issues/227
       "test_to_server_and_to_client"
-      # AssertionError pydevd_tracing.set_trace_to_threads(tracing_func) == 0
-      "test_step_next_step_in_multi_threads"
-      "test_tracing_basic"
-      "test_tracing_other_threads"
-      # subprocess.CalledProcessError
-      "test_find_main_thread_id"
-      # numpy 2 compat
-      "test_evaluate_numpy"
+      # Times out
+      "test_case_sys_exit_multiple_exception_attach"
     ]
     ++ lib.optionals (pythonAtLeast "3.12") [
-      "test_case_handled_and_unhandled_exception_generator"
-      "test_case_stop_async_iteration_exception"
-      "test_case_unhandled_exception_generator"
-      "test_function_breakpoints_async"
       # raise segmentation fault
       # https://github.com/fabioz/PyDev.Debugger/issues/269
       "test_evaluate_expression"
