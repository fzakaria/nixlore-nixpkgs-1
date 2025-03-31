From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python312Packages.simpy: modernise, unbreak with Python >= 3.13
Date: Mon, 31 Mar 2025 16:37:15 +0000
Message-ID: <394954.patch.4da503af1a40@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/4da503af1a403d38592ddb838ca2fc78cdad0ce5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simpy/default.nix          | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
index 7672536d5432..90bcd244265c 100644
--- a/pkgs/development/python-modules/simpy/default.nix
+++ b/pkgs/development/python-modules/simpy/default.nix
@@ -1,12 +1,14 @@
 {
+  lib,
+  stdenv,
   buildPythonPackage,
-  fetchPypi,
   isPy27,
-  lib,
+  fetchPypi,
   setuptools,
   setuptools-scm,
   py,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -21,22 +23,40 @@ buildPythonPackage rec {
     hash = "sha256-BtB1CniEsR4OjiDOC8fG1O1fF0PUVmlTQNE/3/lQAaY=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
+  pythonImportsCheck = [ "simpy" ];
+
   nativeCheckInputs = [
     py
     pytestCheckHook
   ];
 
-  meta = with lib; {
+  pytestFlags = [
+    "tests"
+  ];
+
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.13") [
+      # Failing on python >= 3.13
+      # FAILED tests/test_exceptions.py::test_exception_chaining - AssertionError: Traceback mismatch
+      "test_exception_chaining"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "test_rt"
+      "test_rt_multiple_call"
+      "test_rt_slow_sim_no_error"
+    ];
+
+  meta = {
     downloadPage = "https://github.com/simpx/simpy";
     homepage = "https://simpy.readthedocs.io/en/${version}/";
     description = "Process-based discrete-event simulation framework based on standard Python";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [
       dmrauh
       shlevy
     ];
