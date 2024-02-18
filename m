From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-benchmark: fix build with Python 3.12
Date: Sun, 18 Feb 2024 11:03:54 +0000
Message-ID: <289726.patch.7a755a67860b@nixpkgs.nixlore.dev>
In-Reply-To: <289726@nixpkgs.nixlore.dev>
References: <289726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289726/commits/7a755a67860b62380856767e886efe596ce8e868
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- suppress deprecation warnings
- refactor
---
 .../pytest-benchmark/default.nix              | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index f9011b6d721b..69b5c344236b 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -1,8 +1,8 @@
 { lib
 , aspectlib
 , buildPythonPackage
-, elasticsearch
 , elastic-transport
+, elasticsearch
 , fetchFromGitHub
 , fetchpatch
 , freezegun
@@ -11,34 +11,39 @@
 , py-cpuinfo
 , pygal
 , pytest
-, pytestCheckHook
 , pytest-xdist
+, pytestCheckHook
+, pythonAtLeast
 , pythonOlder
-, isPy311
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pytest-benchmark";
   version = "4.0.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  format = "setuptools";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ionelmc";
-    repo = pname;
-    rev = "v${version}";
+    repo = "pytest-benchmark";
+    rev = "refs/tags/v${version}";
     hash = "sha256-f9Ty4+5PycraxoLUSa9JFusV5Cot6bBWKfOGHZIRR3o=";
   };
 
   patches = [
     (fetchpatch {
+      # Replace distutils.spawn.find_executable with shutil.which, https://github.com/ionelmc/pytest-benchmark/pull/234
       url = "https://github.com/ionelmc/pytest-benchmark/commit/728752d2976ef53fde7e40beb3e55f09cf4d4736.patch";
       hash = "sha256-WIQADCLey5Y79UJUj9J5E02HQ0O86xBh/3IeGLpVrWI=";
     })
   ];
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   buildInputs = [
     pytest
   ];
@@ -70,18 +75,24 @@ buildPythonPackage rec {
     export PATH="$out/bin:$PATH"
   '';
 
-  disabledTests = [
+  pytestFlagsArray = [
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
+  disabledTests = lib.optionals (pythonAtLeast "3.11") [
+    # https://github.com/ionelmc/pytest-benchmark/issues/231
+
+    # Failed: nomatch: '*collected 5 items'
+    "test_abort_broken"
+    # TypeError
+    "test_clonefunc"
+  ] ++ lib.optionals (pythonOlder "3.12") [
     # AttributeError: 'PluginImportFixer' object has no attribute 'find_spec'
     "test_compare_1"
     "test_compare_2"
     "test_regression_checks"
     "test_rendering"
-  ]
-  # tests are broken in 3.11
-  # https://github.com/ionelmc/pytest-benchmark/issues/231
-  ++ lib.optionals isPy311 [
-    "test_abort_broken"
-    "test_clonefunc"
   ];
 
   meta = with lib; {
