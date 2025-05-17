From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python313Packages.meson-python: refactor and adopt
Date: Sat, 17 May 2025 22:56:06 +0000
Message-ID: <408185.patch.4c81a6ae8e24@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/4c81a6ae8e248684311875d73635182660177b46
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the tests, use new lingo and adopt on behalf of the Python team,
since this is a PEP517 builder.
---
 .../python-modules/meson-python/default.nix   | 68 ++++++++++++++++---
 1 file changed, 59 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 365658a2cae7..512a020bd231 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -2,18 +2,24 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonOlder,
+
+  # build-system, dependencies
   meson,
   ninja,
   pyproject-metadata,
   tomli,
-  typing-extensions,
-  pythonOlder,
+
+  # tests
+  cython,
+  pytestCheckHook,
+  pytest-mock,
 }:
 
 buildPythonPackage rec {
   pname = "meson-python";
   version = "0.18.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -21,19 +27,62 @@ buildPythonPackage rec {
     hash = "sha256-xWqZ7J32aaQGYv5GlgMhr25LFBBsFNsihwnBYo4jhI0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     meson
     ninja
     pyproject-metadata
-    tomli
-  ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     meson
     ninja
     pyproject-metadata
-    tomli
-  ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  nativeCheckInputs = [
+    cython
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  disabledTests = [
+    # Tests require a Git checkout
+    "test_configure_data"
+    "test_contents"
+    "test_contents"
+    "test_contents_license_file"
+    "test_contents_subdirs"
+    "test_contents_unstaged"
+    "test_detect_wheel_tag_module"
+    "test_detect_wheel_tag_script"
+    "test_dynamic_version"
+    "test_editable_install"
+    "test_editable_verbose"
+    "test_editble_reentrant"
+    "test_entrypoints"
+    "test_executable_bit"
+    "test_executable_bit"
+    "test_generated_files"
+    "test_install_subdir"
+    "test_license_pep639"
+    "test_limited_api"
+    "test_link_library_in_subproject"
+    "test_local_lib"
+    "test_long_path"
+    "test_meson_build_metadata"
+    "test_pep621_metadata"
+    "test_pure"
+    "test_purelib_and_platlib"
+    "test_reproducible"
+    "test_rpath"
+    "test_scipy_like"
+    "test_sharedlib_in_package"
+    "test_symlinks"
+    "test_uneeded_rpath"
+    "test_user_args"
+    "test_vendored_meson"
+  ];
+
   setupHooks = [ ./add-build-flags.sh ];
 
   meta = {
@@ -42,5 +91,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mesonbuild/meson-python";
     license = [ lib.licenses.mit ];
     maintainers = with lib.maintainers; [ doronbehar ];
+    teams = [ lib.teams.python ];
   };
 }
