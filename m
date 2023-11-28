From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python311Packages.allure-pytest: remove tests parts
Date: Tue, 28 Nov 2023 15:57:17 +0000
Message-ID: <270679.patch.545c49e7d0a0@nixpkgs.nixlore.dev>
In-Reply-To: <270679@nixpkgs.nixlore.dev>
References: <270679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270679/commits/545c49e7d0a00ae95215cd3144c52bb0ba8a8e68
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are no longer shipped with PyPI releases, they are no
part of the meta package
---
 .../python-modules/allure-pytest/default.nix  | 57 ++++---------------
 1 file changed, 12 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/python-modules/allure-pytest/default.nix b/pkgs/development/python-modules/allure-pytest/default.nix
index cdfbf4c142c5..ba86e0723a5d 100644
--- a/pkgs/development/python-modules/allure-pytest/default.nix
+++ b/pkgs/development/python-modules/allure-pytest/default.nix
@@ -1,24 +1,16 @@
 { lib
-, fetchPypi
-, buildPythonPackage
-, six
-, pythonOlder
 , allure-python-commons
+, buildPythonPackage
+, fetchPypi
 , pytest
-, pytestCheckHook
-, pytest-check
-, pytest-flakes
-, pytest-lazy-fixture
-, pytest-rerunfailures
-, pytest-xdist
-, pyhamcrest
-, mock
+, pythonOlder
 , setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "allure-pytest";
   version = "2.13.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -27,52 +19,27 @@ buildPythonPackage rec {
     hash = "sha256-IiQxWejsgc4rUlS0ATgCGYghsbQvEY9p1KKJOWYHx7M=";
   };
 
-  buildInputs = [
-    pytest
-  ];
-
   nativeBuildInputs = [
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "allure_pytest" ];
+  buildInputs = [
+    pytest
+  ];
 
   propagatedBuildInputs = [
     allure-python-commons
-    six
-  ];
-
-  nativeCheckInputs = [
-    pyhamcrest
-    mock
-    pytestCheckHook
-    pytest-check
-    pytest-flakes
-    pytest-lazy-fixture
-    pytest-rerunfailures
-    pytest-xdist
   ];
 
-  pytestFlagsArray = [
-    "--basetemp"
-    "$(mktemp -d)"
-    "--alluredir"
-    "$(mktemp -d allure-results.XXXXXXX)"
-    "-W"
-    "ignore::pytest.PytestExperimentalApiWarning"
-    "-p"
-    "pytester"
-  ];
+  # Tests were moved to the meta package
+  doCheck = false;
 
-  # we are skipping some of the integration tests for now
-  disabledTests = [
-    "test_pytest_check"
-    "test_pytest_check_example"
-    "test_select_by_testcase_id_test"
+  pythonImportsCheck = [
+    "allure_pytest"
   ];
 
   meta = with lib; {
-    description = "Allure pytest integration. It's developed as pytest plugin and distributed via pypi";
+    description = "Allure integrations for Python test frameworks";
     homepage = "https://github.com/allure-framework/allure-python";
     license = licenses.asl20;
     maintainers = with maintainers; [ evanjs ];
