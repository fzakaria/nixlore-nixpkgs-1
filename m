From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python312Packages.deepdiff: 7.0.1 -> 8.0.0
Date: Mon, 14 Oct 2024 16:41:04 +0000
Message-ID: <348567.patch.6b7321000298@nixpkgs.nixlore.dev>
In-Reply-To: <348567@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567/commits/6b732100029877351c9fd6f2a4664de3483f02ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/seperman/deepdiff/compare/refs/tags/7.0.1...8.0.0

Changelog: https://github.com/seperman/deepdiff/releases/tag/8.0.0
---
 .../python-modules/deepdiff/default.nix       | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index 1b806285a32f..ac3ec5983290 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -9,7 +9,7 @@
 
   # dependencies
   click,
-  ordered-set,
+  orderly-set,
   orjson,
 
   # optional-dependencies
@@ -23,11 +23,13 @@
   pyyaml,
   toml,
   tomli-w,
+  polars,
+  pandas,
 }:
 
 buildPythonPackage rec {
   pname = "deepdiff";
-  version = "7.0.1";
+  version = "8.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -36,23 +38,24 @@ buildPythonPackage rec {
     owner = "seperman";
     repo = "deepdiff";
     rev = "refs/tags/${version}";
-    hash = "sha256-HqmAE5sLwyjyUahIUeRIJW0c5eliq/qEzE2FydHwc70=";
+    hash = "sha256-SnVsYQHTgy0sDKabImSXbSeKES2bBxjE6ZtVzrenm+A=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/test_command.py \
-      --replace '/tmp/' "$TMPDIR/"
-  '';
-
   build-system = [
     setuptools
   ];
 
   dependencies = [
     click
-    ordered-set
+    orderly-set
     orjson
   ];
+  pythonRelaxDeps = [
+    # Upstream develops this package as well, and from some reason pins this
+    # dependency to a patch version below this one. No significant changes
+    # happend in that relase, so we shouldn't worry, especially if tests pass.
+    "orderly-set"
+  ];
 
   optional-dependencies = {
     cli = [
@@ -69,12 +72,17 @@ buildPythonPackage rec {
     pytestCheckHook
     python-dateutil
     tomli-w
+    polars
+    pandas
   ] ++ optional-dependencies.cli;
 
   disabledTests = [
     # not compatible with pydantic 2.x
     "test_pydantic1"
     "test_pydantic2"
+    # Require pytest-benchmark
+    "test_cache_deeply_nested_a1"
+    "test_lfu"
   ];
 
   pythonImportsCheck = [ "deepdiff" ];
