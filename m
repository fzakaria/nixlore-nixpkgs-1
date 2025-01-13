From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.fast-histogram: refactor
Date: Mon, 13 Jan 2025 12:34:17 +0000
Message-ID: <373429.patch.06c9cf23aa84@nixpkgs.nixlore.dev>
In-Reply-To: <373429@nixpkgs.nixlore.dev>
References: <373429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373429/commits/06c9cf23aa84608bab0acf7146072d2f65e7656b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fast-histogram/default.nix | 29 +++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/fast-histogram/default.nix b/pkgs/development/python-modules/fast-histogram/default.nix
index 790100108da9..09b5eeac92e3 100644
--- a/pkgs/development/python-modules/fast-histogram/default.nix
+++ b/pkgs/development/python-modules/fast-histogram/default.nix
@@ -1,44 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  pytestCheckHook,
   fetchFromGitHub,
+  hypothesis,
+  numpy,
+  pytest-cov-stub,
+  pytestCheckHook,
   python,
   pythonOlder,
-  setuptools,
   setuptools-scm,
-  numpy,
-  wheel,
-  hypothesis,
-  pytest-cov-stub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "fast-histogram";
   version = "0.14";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "astrofrog";
-    repo = pname;
+    repo = "fast-histogram";
     tag = "v${version}";
-    sha256 = "sha256-vIzDDzz6e7PXArHdZdSSgShuTjy3niVdGtXqgmyJl1w=";
+    hash = "sha256-vIzDDzz6e7PXArHdZdSSgShuTjy3niVdGtXqgmyJl1w=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     hypothesis
     pytest-cov-stub
+    pytestCheckHook
   ];
 
   pytestFlagsArray = [ "${builtins.placeholder "out"}/${python.sitePackages}" ];
@@ -46,8 +44,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "fast_histogram" ];
 
   meta = with lib; {
-    homepage = "https://github.com/astrofrog/fast-histogram";
     description = "Fast 1D and 2D histogram functions in Python";
+    homepage = "https://github.com/astrofrog/fast-histogram";
+    changelog = "https://github.com/astrofrog/fast-histogram/blob/v${version}/CHANGES.md";
     license = licenses.bsd2;
     maintainers = with maintainers; [ ifurther ];
   };
