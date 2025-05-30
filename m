From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.coverage: modernize
Date: Fri, 30 May 2025 17:28:08 +0000
Message-ID: <412425.patch.dacc1dab3e67@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425/commits/dacc1dab3e67b5305e395b02692cd914e8cdec4c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coverage/default.nix       | 75 +++++++++++++++----
 1 file changed, 61 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index b41192c54dd3..bca4d03d4a51 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -1,10 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  mock,
+  fetchFromGitHub,
+  flaky,
+  hypothesis,
+  pytest-xdist,
+  pytestCheckHook,
   pythonOlder,
   setuptools,
+  tomli,
 }:
 
 buildPythonPackage rec {
@@ -12,23 +16,66 @@ buildPythonPackage rec {
   version = "7.8.0";
   pyproject = true;
 
-  # uses f strings
-  disabled = pythonOlder "3.5";
+  src = fetchFromGitHub {
+    owner = "nedbat";
+    repo = "coveragepy";
+    tag = version;
+    hash = "sha256-clnwx9Fa75aLfGe/MZVtIzE8Ah5EY7MQf8g11TSkl/c=";
+  };
+
+  postPatch = ''
+    # don't write to Nix store
+    substituteInPlace tests/conftest.py \
+      --replace-fail 'if WORKER == "none":' "if False:"
+  '';
+
+  build-system = [ setuptools ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ej1is7A7S2/UGghfNXSHTPlGy0YE0rTT6NyozVcMpQE=";
+  optional-dependencies = {
+    toml = lib.optionals (pythonOlder "3.11") [
+      tomli
+    ];
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeCheckInputs = [
+    flaky
+    hypothesis
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin"
+    # import from $out
+    rm -r coverage
+  '';
+
+  disabledTests = [
+    "test_all_our_source_files"
+    "test_doctest"
+    "test_files_up_one_level"
+    "test_get_encoded_zip_files"
+    "test_metadata"
+    "test_more_metadata"
+    "test_multi"
+    "test_no_duplicate_packages"
+    "test_xdist_sys_path_nuttiness_is_fixed"
+    "test_zipfile"
+  ];
 
-  # No tests in archive
-  doCheck = false;
-  nativeCheckInputs = [ mock ];
+  disabledTestPaths = [
+    "tests/test_debug.py"
+    "tests/test_plugins.py"
+    "tests/test_process.py"
+    "tests/test_report.py"
+    "tests/test_venv.py"
+  ];
 
   meta = {
-    description = "Code coverage measurement for python";
-    homepage = "https://coverage.readthedocs.io/";
-    license = lib.licenses.bsd3;
+    changelog = "https://github.com/nedbat/coveragepy/blob/${src.tag}/CHANGES.rst";
+    description = "Code coverage measurement for Python";
+    homepage = "https://github.com/nedbat/coveragepy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
