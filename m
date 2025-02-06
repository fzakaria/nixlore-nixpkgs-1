From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpydoc: cleanup and skip failing tests
Date: Thu, 06 Feb 2025 22:59:19 +0000
Message-ID: <379945.patch.a74399e7beab@nixpkgs.nixlore.dev>
In-Reply-To: <379945@nixpkgs.nixlore.dev>
References: <379945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379945/commits/a74399e7beab797862cd0fd20b5aa36b9a9695d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpydoc/default.nix       | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/numpydoc/default.nix b/pkgs/development/python-modules/numpydoc/default.nix
index d651c5f4fd01..a0420c27548d 100644
--- a/pkgs/development/python-modules/numpydoc/default.nix
+++ b/pkgs/development/python-modules/numpydoc/default.nix
@@ -2,13 +2,19 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
+
+  # build-system
   setuptools,
+
+  # dependencies
   jinja2,
   sphinx,
   tabulate,
-  pytestCheckHook,
+
+  # tests
   matplotlib,
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,23 +22,15 @@ buildPythonPackage rec {
   version = "1.8.0";
   pyproject = true;
 
-  disabled = isPy27;
-
   src = fetchPypi {
     inherit pname;
     inherit version;
     hash = "sha256-AiOQq3RkpE+HN/efizHOHTz6S0r3nMqhqsXoNo21h/s=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "--cov-report=" "" \
-      --replace "--cov=numpydoc" ""
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     jinja2
     sphinx
     tabulate
@@ -40,6 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     matplotlib
+    pytest-cov-stub
     pytestCheckHook
   ];
 
@@ -47,7 +46,11 @@ buildPythonPackage rec {
     # https://github.com/numpy/numpydoc/issues/373
     "test_MyClass"
     "test_my_function"
-    "test_reference"
+
+    # AttributeError: 'MockApp' object has no attribute '_exception_on_warning'
+    "test_mangle_docstring_validation_exclude"
+    "test_mangle_docstring_validation_warnings"
+    "test_mangle_docstrings_overrides"
   ];
 
   pythonImportsCheck = [ "numpydoc" ];
