From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydantic_1: 1.10.16 -> 1.10.18
Date: Sun, 01 Sep 2024 21:55:05 +0000
Message-ID: <338896.patch.a8fb6a1b374c@nixpkgs.nixlore.dev>
In-Reply-To: <338896@nixpkgs.nixlore.dev>
References: <338896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338896/commits/a8fb6a1b374c5495a42c1774e226dc38e01fc61a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic/compare/refs/tags/v1.10.16...v1.10.18

Changelog: https://github.com/pydantic/pydantic/blob/v1.10.18/HISTORY.md
---
 .../development/python-modules/pydantic/1.nix | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index 2b268d2bf543..c4d76ed0a87a 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   cython_0,
+  distutils,
   email-validator,
   fetchFromGitHub,
   pytest-mock,
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.16";
+  version = "1.10.18";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -25,47 +26,33 @@ buildPythonPackage rec {
     owner = "pydantic";
     repo = "pydantic";
     rev = "refs/tags/v${version}";
-    hash = "sha256-dn/ZsxbkyK2sJxpo6IsoMBRjq1STdu+xuqHXoNG+Kzk=";
+    hash = "sha256-IFctgyZAURVlUAYppwWjGU1k7Alo9w28CQfhdSjxZJ8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     cython_0
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
 
-  propagatedBuildInputs = [ typing-extensions ];
+  dependencies = [ typing-extensions ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     dotenv = [ python-dotenv ];
     email = [ email-validator ];
   };
 
   nativeCheckInputs = [
+    distutils
     pytest-mock
     pytest7CheckHook
-  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
-
-  pytestFlagsArray = [
-    # https://github.com/pydantic/pydantic/issues/4817
-    "-W"
-    "ignore::pytest.PytestReturnNotNoneWarning"
-  ];
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
 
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
