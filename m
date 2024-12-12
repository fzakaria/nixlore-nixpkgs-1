From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.preprocess-cancellation: only use poetry-core
Date: Thu, 12 Dec 2024 16:58:10 +0000
Message-ID: <364654.patch.a3881c16952e@nixpkgs.nixlore.dev>
In-Reply-To: <364654@nixpkgs.nixlore.dev>
References: <364654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364654/commits/a3881c16952efbd1383fe0501b28f1b369d8f465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../preprocess-cancellation/default.nix       | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
index 7294e7808e57..443c115b0201 100644
--- a/pkgs/development/python-modules/preprocess-cancellation/default.nix
+++ b/pkgs/development/python-modules/preprocess-cancellation/default.nix
@@ -4,7 +4,6 @@
   pythonOlder,
   fetchFromGitHub,
   poetry-core,
-  setuptools,
   shapely,
   pytestCheckHook,
 }:
@@ -13,7 +12,7 @@ buildPythonPackage rec {
   pname = "preprocess-cancellation";
   version = "0.2.1";
   disabled = pythonOlder "3.6"; # >= 3.6
-  format = "pyproject";
+  pyproject = true;
 
   # No tests in PyPI
   src = fetchFromGitHub {
@@ -26,22 +25,20 @@ buildPythonPackage rec {
   postPatch = ''
     sed -i "/^addopts/d" pyproject.toml
 
-    # setuptools 61 compatibility
-    # error: Multiple top-level packages discovered in a flat-layout: ['STLs', 'GCode'].
-    mkdir tests
-    mv GCode STLs test_* tests
-    substituteInPlace tests/test_preprocessor.py \
-      --replace "./GCode" "./tests/GCode"
-    substituteInPlace tests/test_preprocessor_with_shapely.py \
-      --replace "./GCode" "./tests/GCode"
+    cat >> pyproject.toml << EOF
+    [build-system]
+    requires = ["poetry-core"]
+    build-backend = "poetry.core.masonry.api"
+    EOF
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
-    setuptools
   ];
 
-  propagatedBuildInputs = [ shapely ];
+  optional-dependencies = {
+    shapely = [ shapely ];
+  };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
