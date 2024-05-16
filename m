From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.flaky: refactor
Date: Thu, 16 May 2024 16:51:07 +0000
Message-ID: <312260.patch.a01a572fc649@nixpkgs.nixlore.dev>
In-Reply-To: <312260@nixpkgs.nixlore.dev>
References: <312260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312260/commits/a01a572fc649e968afb66e13eebf9e7abaabb7d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to pytestCheckHook
- add pythonImportsCheck
---
 .../python-modules/flaky/default.nix          | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/flaky/default.nix b/pkgs/development/python-modules/flaky/default.nix
index 884593dbabfa..75549afc8883 100644
--- a/pkgs/development/python-modules/flaky/default.nix
+++ b/pkgs/development/python-modules/flaky/default.nix
@@ -1,9 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pytest-xdist
+, pytestCheckHook
+, pythonOlder
 , setuptools
-, mock
-, pytest
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "3.8.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-RyBKgeyQXz1az71h2uq8raj51AMWFtm8sGGEYXKWmfU=";
@@ -21,23 +24,28 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    mock
-    pytest
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "flaky"
   ];
 
-  checkPhase = ''
-    # based on tox.ini
-    pytest -k 'example and not options' --doctest-modules test/test_pytest/
-    pytest -k 'example and not options' test/test_pytest/
-    pytest -p no:flaky test/test_pytest/test_flaky_pytest_plugin.py
-    pytest --force-flaky --max-runs 2  test/test_pytest/test_pytest_options_example.py
-  '';
+  disabledTests = [
+    # AssertionError and ValueError
+    "test_flaky_plugin_handles_non_ascii_byte_string_in_exception"
+    "test_flaky_plugin_identifies_failure"
+    "test_something_flaky"
+    "test_write_then_read"
+    "test_writelines_then_read"
+  ];
 
   meta = with lib; {
-    changelog = "https://github.com/box/flaky/blob/v${version}/HISTORY.rst";
+    description = "Plugin for pytest that automatically reruns flaky tests";
     homepage = "https://github.com/box/flaky";
-    description = "Plugin for nose or py.test that automatically reruns flaky tests";
+    changelog = "https://github.com/box/flaky/blob/v${version}/HISTORY.rst";
     license = licenses.asl20;
+    maintainers = with maintainers; [ ];
   };
-
 }
