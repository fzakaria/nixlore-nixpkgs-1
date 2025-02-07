From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydantic_1: 1.10.16 -> 1.10.21
Date: Fri, 07 Feb 2025 08:54:01 +0000
Message-ID: <380036.patch.85df60475bae@nixpkgs.nixlore.dev>
In-Reply-To: <380036@nixpkgs.nixlore.dev>
References: <380036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380036/commits/85df60475bae271c21dfebdc0bbf54e81683e833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic/compare/v1.10.16...v1.10.21
---
 .../development/python-modules/pydantic/1.nix | 66 ++++++++-----------
 1 file changed, 26 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index cfd0df8c7603..0fa36cec41a1 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -1,41 +1,44 @@
 {
   lib,
   buildPythonPackage,
-  cython_0,
-  email-validator,
   fetchFromGitHub,
-  pytest-mock,
-  pytest7CheckHook,
-  python-dotenv,
-  pythonAtLeast,
-  pythonOlder,
+
+  # build-system
+  cython,
   setuptools,
+
+  # dependencies
   typing-extensions,
-  libxcrypt,
+
+  # optional-dependencies
+  python-dotenv,
+  email-validator,
+
+  # tests
+  distutils,
+  pytest-mock,
+  pytest7CheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.16";
+  version = "1.10.21";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-dn/ZsxbkyK2sJxpo6IsoMBRjq1STdu+xuqHXoNG+Kzk=";
+    tag = "v${version}";
+    hash = "sha256-0kwqJsay+4xh+jgDStNciRPJmuqm8GzA+6ble4K4HuI=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
+    cython
     setuptools
-    cython_0
   ];
 
-  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
-
-  propagatedBuildInputs = [ typing-extensions ];
+  dependencies = [ typing-extensions ];
 
   optional-dependencies = {
     dotenv = [ python-dotenv ];
@@ -43,38 +46,21 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    distutils
     pytest-mock
     pytest7CheckHook
+    writableTmpDirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [
-    # https://github.com/pydantic/pydantic/issues/4817
-    "-W"
-    "ignore::pytest.PytestReturnNotNoneWarning"
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # depends on distuils
-    "test_cython_function_untouched"
-    # AssertionError on exact types and wording
-    "test_model_subclassing_abstract_base_classes_without_implementation_raises_exception"
-    "test_partial_specification_name"
-    "test_secretfield"
-  ];
-
   enableParallelBuilding = true;
 
   pythonImportsCheck = [ "pydantic" ];
 
-  meta = with lib; {
+  meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
     changelog = "https://github.com/pydantic/pydantic/blob/v${version}/HISTORY.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ wd15 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wd15 ];
   };
 }
