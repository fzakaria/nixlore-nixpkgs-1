From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meson-python: disable failing Darwin tests
Date: Tue, 03 Jun 2025 23:48:25 +0000
Message-ID: <413750.patch.8e8703ede624@nixpkgs.nixlore.dev>
In-Reply-To: <413750@nixpkgs.nixlore.dev>
References: <413750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413750/commits/8e8703ede6248e7b52decf31fe2d4229d32a0613
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables failing tests on Darwin, see NixOS/nixpkgs#413252 and mesonbuild/meson-python's issue 760.

Closes: #413252
---
 .../python-modules/meson-python/default.nix   | 80 ++++++++++---------
 1 file changed, 43 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 512a020bd231..2d0808af1bb0 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -14,6 +14,7 @@
   cython,
   pytestCheckHook,
   pytest-mock,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -45,43 +46,48 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
-  disabledTests = [
-    # Tests require a Git checkout
-    "test_configure_data"
-    "test_contents"
-    "test_contents"
-    "test_contents_license_file"
-    "test_contents_subdirs"
-    "test_contents_unstaged"
-    "test_detect_wheel_tag_module"
-    "test_detect_wheel_tag_script"
-    "test_dynamic_version"
-    "test_editable_install"
-    "test_editable_verbose"
-    "test_editble_reentrant"
-    "test_entrypoints"
-    "test_executable_bit"
-    "test_executable_bit"
-    "test_generated_files"
-    "test_install_subdir"
-    "test_license_pep639"
-    "test_limited_api"
-    "test_link_library_in_subproject"
-    "test_local_lib"
-    "test_long_path"
-    "test_meson_build_metadata"
-    "test_pep621_metadata"
-    "test_pure"
-    "test_purelib_and_platlib"
-    "test_reproducible"
-    "test_rpath"
-    "test_scipy_like"
-    "test_sharedlib_in_package"
-    "test_symlinks"
-    "test_uneeded_rpath"
-    "test_user_args"
-    "test_vendored_meson"
-  ];
+  disabledTests =
+    [
+      # Tests require a Git checkout
+      "test_configure_data"
+      "test_contents"
+      "test_contents_license_file"
+      "test_contents_subdirs"
+      "test_contents_unstaged"
+      "test_detect_wheel_tag_module"
+      "test_detect_wheel_tag_script"
+      "test_dynamic_version"
+      "test_editable_install"
+      "test_editable_verbose"
+      "test_editble_reentrant"
+      "test_entrypoints"
+      "test_executable_bit"
+      "test_generated_files"
+      "test_install_subdir"
+      "test_license_pep639"
+      "test_limited_api"
+      "test_link_library_in_subproject"
+      "test_local_lib"
+      "test_long_path"
+      "test_meson_build_metadata"
+      "test_pep621_metadata"
+      "test_pure"
+      "test_purelib_and_platlib"
+      "test_reproducible"
+      "test_rpath"
+      "test_scipy_like"
+      "test_sharedlib_in_package"
+      "test_symlinks"
+      "test_uneeded_rpath"
+      "test_user_args"
+      "test_vendored_meson"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # See NixOS/nixpkgs#413252 and mesonbuild/meson-python#760
+      "test_tag_platlib_wheel"
+      "test_tag_stable_abi"
+      "test_wheel_tag"
+    ];
 
   setupHooks = [ ./add-build-flags.sh ];
 
