From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy-extensions: 1.0.0 -> 1.1.0
Date: Sun, 27 Apr 2025 09:11:55 +0000
Message-ID: <402240.patch.e9ab8e889a6f@nixpkgs.nixlore.dev>
In-Reply-To: <402240@nixpkgs.nixlore.dev>
References: <402240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402240/commits/e9ab8e889a6f41e3f36b63bb5e1a1281a94d1f89
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python/mypy_extensions/compare/1.0.0...1.1.0

The `test_py36_class_syntax_usage` test currently fails on Python 3.14.
It has been disabled for now.

Upstream replaced their `setup.py` why `pyproject.toml` in 6d9c7b756486a654e795095d393bf8206cd11dea [2].
The nix package has been adjusted accordingly.
In the same commit, upstream deprecated Python 3.7 support, and nixpkgs doesn't ship 3.5 or older anymore.
This means the conditional checking for 3.5 or older can be dropped.

Upstream also implicitly dropped python 2 support: The now-required flit-core does not support python 2.

The test failure on python 3.11+ [3] was fixed upstream in cd8b0c9c9561d806db4644d772e4ab43279d3d1a [4].

[1] https://github.com/python/mypy_extensions/issues/65
[2] https://github.com/python/mypy_extensions/commit/6d9c7b756486a654e795095d393bf8206cd11dea
[3] https://github.com/python/mypy_extensions/issues/24
[4] https://github.com/python/mypy_extensions/pull/28/commits/cd8b0c9c9561d806db4644d772e4ab43279d3d1a
---
 .../python-modules/mypy/extensions.nix        | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/extensions.nix b/pkgs/development/python-modules/mypy/extensions.nix
index 3282a6b6e863..c40ed6441717 100644
--- a/pkgs/development/python-modules/mypy/extensions.nix
+++ b/pkgs/development/python-modules/mypy/extensions.nix
@@ -2,41 +2,41 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  typing,
+  flit-core,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "mypy-extensions";
-  version = "1.0.0";
+  version = "1.1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python";
     repo = "mypy_extensions";
-    rev = version;
-    hash = "sha256-gOfHC6dUeBE7SsWItpUHHIxW3wzhPM5SuGW1U8P7DD0=";
+    tag = version;
+    hash = "sha256-HNAFsWX4tU9hfZkKxLNJn1J+H3uTesQflbRPlo3GQ4k=";
   };
 
-  propagatedBuildInputs = lib.optional (pythonOlder "3.5") typing;
+  dependencies = [ flit-core ];
 
   # make the testsuite run with pytest, so we can disable individual tests
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [ "tests/testextensions.py" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.11") [
-    # https://github.com/python/mypy_extensions/issues/24
-    "test_typeddict_errors"
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/python/mypy_extensions/issues/65
+    "test_py36_class_syntax_usage"
   ];
 
   pythonImportsCheck = [ "mypy_extensions" ];
 
-  meta = with lib; {
+  meta = {
     description = "Experimental type system extensions for programs checked with the mypy typechecker";
     homepage = "https://www.mypy-lang.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lnl7 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lnl7 ];
   };
 }
