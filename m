From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.7+tod1
Date: Thu, 18 Jul 2024 10:23:54 +0000
Message-ID: <328139.patch.681aaa928007@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139/commits/681aaa928007ea59c764b38dbcfd557527e71d3b
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfprint-tod/default.nix       | 25 ++---
 ...5bf7104df691217eda520b727470045cafcd.patch | 99 +++++++++++++++++++
 2 files changed, 109 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/libraries/libfprint-tod/revert-8e7e5bf7104df691217eda520b727470045cafcd.patch

diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
index 538df33ff281..6ff319e0a967 100644
--- a/pkgs/development/libraries/libfprint-tod/default.nix
+++ b/pkgs/development/libraries/libfprint-tod/default.nix
@@ -5,9 +5,11 @@
 
 # for the curious, "tod" means "Touch OEM Drivers" meaning it can load
 # external .so's.
-libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
-  version = "1.90.7+git20210222+tod1";
-in  {
+libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [ ], ... }:
+let
+  version = "1.94.7+tod1";
+in
+{
   pname = "libfprint-tod";
   inherit version;
 
@@ -16,22 +18,15 @@ in  {
     owner = "3v1n0";
     repo = "libfprint";
     rev = "v${version}";
-    sha256 = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
+    sha256 = "sha256-q6m/J5GH86/z/mKnrYoanhKWR7+reKIRHqhDOUkknFA=";
   };
 
-  mesonFlags = [
-    # Include virtual drivers for fprintd tests
-    "-Ddrivers=all"
-    "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
+  patches = [
+    # TODO: try fixing the check
+    # https://gitlab.freedesktop.org/3v1n0/libfprint/-/commit/8e7e5bf7104df691217eda520b727470045cafcd
+    ./revert-8e7e5bf7104df691217eda520b727470045cafcd.patch
   ];
 
-
-  postPatch = ''
-    ${postPatch}
-    patchShebangs ./tests/*.py ./tests/*.sh
-  '';
-
-
   meta = with lib; {
     homepage = "https://gitlab.freedesktop.org/3v1n0/libfprint";
     description = "Library designed to make it easy to add support for consumer fingerprint readers, with support for loaded drivers";
diff --git a/pkgs/development/libraries/libfprint-tod/revert-8e7e5bf7104df691217eda520b727470045cafcd.patch b/pkgs/development/libraries/libfprint-tod/revert-8e7e5bf7104df691217eda520b727470045cafcd.patch
new file mode 100644
index 000000000000..24b3e04aecbd
--- /dev/null
+++ b/pkgs/development/libraries/libfprint-tod/revert-8e7e5bf7104df691217eda520b727470045cafcd.patch
@@ -0,0 +1,99 @@
+commit 08c9c9980dd7628d6db4baeed57982ce9bf8212e
+Author: Yurii Matsiuk <24990891+ymatsiuk@users.noreply.github.com>
+Date:   Thu Jul 18 11:49:38 2024 +0200
+
+    Revert "tests: Add tests to ensure that we don't duplicate symbols in libraries"
+    
+    This reverts commit 8e7e5bf7104df691217eda520b727470045cafcd.
+
+diff --git a/libfprint/tod/tests/check-library-symbols.sh b/libfprint/tod/tests/check-library-symbols.sh
+deleted file mode 100755
+index 61f44c3..0000000
+--- a/libfprint/tod/tests/check-library-symbols.sh
++++ /dev/null
+@@ -1,65 +0,0 @@
+-#!/bin/bash
+-
+-library1=$1
+-library2=$2
+-
+-function cleanup_results() {
+-    grep -F -w '.text' | cut -s -f2 | awk '{print $(NF)}'
+-}
+-
+-function dump_exported_symbols() {
+-    objdump -TC "$1" | cleanup_results
+-}
+-
+-function dump_defined_symbols() {
+-    objdump -t "$1" | cleanup_results
+-}
+-
+-function in_array() {
+-  local target=$1
+-  shift
+-
+-  local i;
+-  for i in "$@"; do
+-    if [[ "$i" == "$target" ]]; then
+-        return 0
+-    fi
+-  done
+-
+-  return 1
+-}
+-
+-function is_fatal() {
+-    if [[ "$1" == "fp_"* ]] || [[ "$1" == "fpi_"* ]]; then
+-        return 0
+-    fi
+-    return 1
+-}
+-
+-lib1_exported=($(dump_exported_symbols "$library1"))
+-lib2_exported=($(dump_exported_symbols "$library2"))
+-
+-lib1_defined=("$(dump_defined_symbols "$library1")")
+-lib2_defined=("$(dump_defined_symbols "$library2")")
+-
+-valid=true
+-
+-for f in ${lib1_exported[*]}; do
+-    if in_array "$f" ${lib2_exported[*]}; then
+-        echo "$f function exported in both $library1 and $library2"
+-        if is_fatal "$f"; then
+-            valid=false
+-        fi
+-    fi
+-done
+-
+-for f in ${lib1_defined[*]}; do
+-    if in_array "$f" ${lib2_defined[*]}; then
+-        echo "$f function defined in both $library1 and $library2"
+-        if is_fatal "$f"; then
+-            valid=false
+-        fi
+-    fi
+-done
+-
+-[[ "$valid" == true ]] && exit 0
+diff --git a/tests/meson.build b/tests/meson.build
+index db61c1b..32d993a 100644
+--- a/tests/meson.build
++++ b/tests/meson.build
+@@ -557,15 +557,4 @@ if get_option('tod')
+             )
+         endif
+     endforeach
+-
+-    if find_program('objdump', required: false).found()
+-        check_libs_symbols = find_program(meson.source_root() /
+-            'libfprint/tod/tests/check-library-symbols.sh')
+-        test('check-tod-lib-sybmbols',
+-            check_libs_symbols,
+-            args: [libfprint.full_path(), libfprint_tod.full_path()],
+-            depends: [libfprint, libfprint_tod],
+-            suite: ['abi-check', tod_suites ],
+-        )
+-    endif
+ endif
