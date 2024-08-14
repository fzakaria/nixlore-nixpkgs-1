From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nodejs: move patches to subdirectory
Date: Wed, 14 Aug 2024 16:40:55 +0000
Message-ID: <334662.patch.74859b519372@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/74859b5193720006dc5d97239f91f82a490e72e9
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to use tab completion when editing Nix files in Node.js
package directory.
---
 .../web/nodejs/bin-sh-node-run-v22.patch      |  14 --
 .../nodejs/bypass-darwin-xcrun-node16.patch   |  76 ---------
 .../web/nodejs/configure-armv6-vfpv2.patch    |  15 --
 .../nodejs/configure-emulator-node18.patch    | 138 -----------------
 .../web/nodejs/configure-emulator.patch       | 146 ------------------
 ...win-v8-system-instrumentation-node19.patch |  16 --
 ...ble-darwin-v8-system-instrumentation.patch |  16 --
 .../web/nodejs/fix-npm-patch-paths.sh         |   8 +-
 .../gyp-patches-pre-v22-import-sys.patch      |  24 ---
 .../nodejs/gyp-patches-v22-import-sys.patch   |  14 --
 .../node-npm-build-npm-package-logic.patch    |  95 ------------
 .../nodejs/patches/bin-sh-node-run-v22.patch  |  14 ++
 .../patches/bypass-darwin-xcrun-node16.patch  |  76 +++++++++
 .../patches/configure-armv6-vfpv2.patch       |  15 ++
 .../patches/configure-emulator-node18.patch   | 138 +++++++++++++++++
 .../nodejs/patches/configure-emulator.patch   | 146 ++++++++++++++++++
 ...win-v8-system-instrumentation-node19.patch |  16 ++
 ...ble-darwin-v8-system-instrumentation.patch |  16 ++
 .../gyp-patches-pre-v22-import-sys.patch      |  24 +++
 .../patches/gyp-patches-v22-import-sys.patch  |  14 ++
 .../node-npm-build-npm-package-logic.patch    |  95 ++++++++++++
 .../patches/revert-arm64-pointer-auth.patch   |  13 ++
 .../patches/trap-handler-backport.patch       |  76 +++++++++
 .../patches/use-correct-env-in-tests.patch    |  17 ++
 .../nodejs/patches/v18-openssl-3.0.14.patch   |  24 +++
 .../nodejs/revert-arm64-pointer-auth.patch    |  13 --
 .../web/nodejs/trap-handler-backport.patch    |  76 ---------
 .../web/nodejs/use-correct-env-in-tests.patch |  17 --
 .../web/nodejs/v18-openssl-3.0.14.patch       |  24 ---
 pkgs/development/web/nodejs/v18.nix           |  22 +--
 pkgs/development/web/nodejs/v20.nix           |  14 +-
 pkgs/development/web/nodejs/v22.nix           |  16 +-
 32 files changed, 714 insertions(+), 714 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/bin-sh-node-run-v22.patch
 delete mode 100644 pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch
 delete mode 100644 pkgs/development/web/nodejs/configure-armv6-vfpv2.patch
 delete mode 100644 pkgs/development/web/nodejs/configure-emulator-node18.patch
 delete mode 100644 pkgs/development/web/nodejs/configure-emulator.patch
 delete mode 100644 pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation-node19.patch
 delete mode 100644 pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation.patch
 delete mode 100644 pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
 delete mode 100644 pkgs/development/web/nodejs/gyp-patches-v22-import-sys.patch
 delete mode 100644 pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
 create mode 100644 pkgs/development/web/nodejs/patches/bin-sh-node-run-v22.patch
 create mode 100644 pkgs/development/web/nodejs/patches/bypass-darwin-xcrun-node16.patch
 create mode 100644 pkgs/development/web/nodejs/patches/configure-armv6-vfpv2.patch
 create mode 100644 pkgs/development/web/nodejs/patches/configure-emulator-node18.patch
 create mode 100644 pkgs/development/web/nodejs/patches/configure-emulator.patch
 create mode 100644 pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation-node19.patch
 create mode 100644 pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation.patch
 create mode 100644 pkgs/development/web/nodejs/patches/gyp-patches-pre-v22-import-sys.patch
 create mode 100644 pkgs/development/web/nodejs/patches/gyp-patches-v22-import-sys.patch
 create mode 100644 pkgs/development/web/nodejs/patches/node-npm-build-npm-package-logic.patch
 create mode 100644 pkgs/development/web/nodejs/patches/revert-arm64-pointer-auth.patch
 create mode 100644 pkgs/development/web/nodejs/patches/trap-handler-backport.patch
 create mode 100644 pkgs/development/web/nodejs/patches/use-correct-env-in-tests.patch
 create mode 100644 pkgs/development/web/nodejs/patches/v18-openssl-3.0.14.patch
 delete mode 100644 pkgs/development/web/nodejs/revert-arm64-pointer-auth.patch
 delete mode 100644 pkgs/development/web/nodejs/trap-handler-backport.patch
 delete mode 100644 pkgs/development/web/nodejs/use-correct-env-in-tests.patch
 delete mode 100644 pkgs/development/web/nodejs/v18-openssl-3.0.14.patch

diff --git a/pkgs/development/web/nodejs/bin-sh-node-run-v22.patch b/pkgs/development/web/nodejs/bin-sh-node-run-v22.patch
deleted file mode 100644
index 3fd142a3e440..000000000000
--- a/pkgs/development/web/nodejs/bin-sh-node-run-v22.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-Fixes test/parallel/test-node-run.js subtest.
-
-Note that this techinically depends on an impurity during build, see
-also https://github.com/NixOS/nix/issues/6081. Currently stdenv allows
-/bin/sh as an impure host dependency on Darwin, so we are guaranteed to
-have it to certain degree, although it is very hacky.
-
---- a/test/fixtures/run-script/node_modules/.bin/positional-args
-+++ b/test/fixtures/run-script/node_modules/.bin/positional-args
-@@ -1,3 +1,3 @@
--#!/bin/bash
-+#!/bin/sh
- echo "Arguments: '$@'"
- echo "The total number of arguments are: $#"
diff --git a/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch b/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch
deleted file mode 100644
index ba998c0510be..000000000000
--- a/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-Avoids needing xcrun or xcodebuild in PATH for native package builds
-
---- a/tools/gyp/pylib/gyp/xcode_emulation.py
-+++ b/tools/gyp/pylib/gyp/xcode_emulation.py
-@@ -522,7 +522,13 @@ class XcodeSettings:
-         # Since the CLT has no SDK paths anyway, returning None is the
-         # most sensible route and should still do the right thing.
-         try:
--            return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
-+            #return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
-+            return {
-+                "--show-sdk-platform-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform",
-+                "--show-sdk-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk",
-+                "--show-sdk-build-version": "19A547",
-+                "--show-sdk-version": "10.15"
-+            }[infoitem]
-         except GypError:
-             pass
- 
-@@ -1499,7 +1505,8 @@ def XcodeVersion():
-     version = ""
-     build = ""
-     try:
--        version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
-+        #version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
-+        version_list = []
-         # In some circumstances xcodebuild exits 0 but doesn't return
-         # the right results; for example, a user on 10.7 or 10.8 with
-         # a bogus path set via xcode-select
-@@ -1510,7 +1517,8 @@ def XcodeVersion():
-         version = version_list[0].split()[-1]  # Last word on first line
-         build = version_list[-1].split()[-1]  # Last word on last line
-     except GypError:  # Xcode not installed so look for XCode Command Line Tools
--        version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
-+        #version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
-+        version = "11.0.0.0.1.1567737322"
-         if not version:
-             raise GypError("No Xcode or CLT version detected!")
-     # Be careful to convert "4.2.3" to "0423" and "11.0.0" to "1100":
---- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
-+++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
-@@ -522,7 +522,13 @@ class XcodeSettings:
-         # Since the CLT has no SDK paths anyway, returning None is the
-         # most sensible route and should still do the right thing.
-         try:
--            return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
-+            #return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
-+            return {
-+                "--show-sdk-platform-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform",
-+                "--show-sdk-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk",
-+                "--show-sdk-build-version": "19A547",
-+                "--show-sdk-version": "10.15"
-+            }[infoitem]
-         except GypError:
-             pass
- 
-@@ -1499,7 +1505,8 @@ def XcodeVersion():
-     version = ""
-     build = ""
-     try:
--        version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
-+        #version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
-+        version_list = []
-         # In some circumstances xcodebuild exits 0 but doesn't return
-         # the right results; for example, a user on 10.7 or 10.8 with
-         # a bogus path set via xcode-select
-@@ -1510,7 +1517,8 @@ def XcodeVersion():
-         version = version_list[0].split()[-1]  # Last word on first line
-         build = version_list[-1].split()[-1]  # Last word on last line
-     except GypError:  # Xcode not installed so look for XCode Command Line Tools
--        version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
-+        #version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
-+        version = "11.0.0.0.1.1567737322"
-         if not version:
-             raise GypError("No Xcode or CLT version detected!")
-     # Be careful to convert "4.2.3" to "0423" and "11.0.0" to "1100":
diff --git a/pkgs/development/web/nodejs/configure-armv6-vfpv2.patch b/pkgs/development/web/nodejs/configure-armv6-vfpv2.patch
deleted file mode 100644
index 0bb7c8160249..000000000000
--- a/pkgs/development/web/nodejs/configure-armv6-vfpv2.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Allows ARM FPU to be set to vfpv2, e.g. for Raspberry Pi.
-
-See https://github.com/nodejs/node/issues/44357#issuecomment-1235821878
-
---- a/configure.py
-+++ b/configure.py
-@@ -50,7 +50,7 @@
- valid_arch = ('arm', 'arm64', 'ia32', 'mips', 'mipsel', 'mips64el', 'ppc',
-               'ppc64', 'x64', 'x86', 'x86_64', 's390x', 'riscv64', 'loong64')
- valid_arm_float_abi = ('soft', 'softfp', 'hard')
--valid_arm_fpu = ('vfp', 'vfpv3', 'vfpv3-d16', 'neon')
-+valid_arm_fpu = ('vfp', 'vfpv2', 'vfpv3', 'vfpv3-d16', 'neon')
- valid_mips_arch = ('loongson', 'r1', 'r2', 'r6', 'rx')
- valid_mips_fpu = ('fp32', 'fp64', 'fpxx')
- valid_mips_float_abi = ('soft', 'hard')
diff --git a/pkgs/development/web/nodejs/configure-emulator-node18.patch b/pkgs/development/web/nodejs/configure-emulator-node18.patch
deleted file mode 100644
index f7faddb7e005..000000000000
--- a/pkgs/development/web/nodejs/configure-emulator-node18.patch
+++ /dev/null
@@ -1,138 +0,0 @@
-From 4b83f714c821d6d4d2306673ee3a87907cfec80e Mon Sep 17 00:00:00 2001
-From: Ivan Trubach <mr.trubach@icloud.com>
-Date: Fri, 19 Jul 2024 10:45:13 +0300
-Subject: [PATCH] build: support setting an emulator from configure script
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-V8’s JIT infrastructure requires binaries such as mksnapshot to be run
-during the build. However, these binaries must have the same bit-width
-as the host platform (e.g. a x86_64 build platform targeting ARMv6 needs
-to produce a 32-bit binary).
-
-To work around this issue, allow building the binaries for the host
-platform and running them on the build platform with an emulator.
-
-Based on Buildroot’s nodejs-src 0001-add-qemu-wrapper-support.patch.
-https://gitlab.com/buildroot.org/buildroot/-/blob/c1d5eada4d4db9eeaa1c44dd1dea95a67c8a70ca/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch
-
-Upstream: https://github.com/nodejs/node/pull/53899
----
- common.gypi              |  1 +
- configure.py             | 14 ++++++++++++++
- node.gyp                 |  3 +++
- tools/v8_gypfiles/v8.gyp |  4 ++++
- 4 files changed, 22 insertions(+)
-
-diff --git a/common.gypi b/common.gypi
-index ec92c9df4c..6474495ab6 100644
---- a/common.gypi
-+++ b/common.gypi
-@@ -13,6 +13,7 @@
-     'enable_pgo_generate%': '0',
-     'enable_pgo_use%': '0',
-     'python%': 'python',
-+    'emulator%': [],
- 
-     'node_shared%': 'false',
-     'force_dynamic_crt%': 0,
-diff --git a/configure.py b/configure.py
-index 82916748fd..10dc0becbb 100755
---- a/configure.py
-+++ b/configure.py
-@@ -112,6 +112,12 @@ parser.add_argument('--dest-cpu',
-     choices=valid_arch,
-     help=f"CPU architecture to build for ({', '.join(valid_arch)})")
- 
-+parser.add_argument('--emulator',
-+    action='store',
-+    dest='emulator',
-+    default=None,
-+    help='emulator command that can run executables built for the target system')
-+
- parser.add_argument('--cross-compiling',
-     action='store_true',
-     dest='cross_compiling',
-@@ -2160,6 +2166,14 @@ write('config.mk', do_not_edit + config_str)
- gyp_args = ['--no-parallel', '-Dconfiguring_node=1']
- gyp_args += ['-Dbuild_type=' + config['BUILDTYPE']]
- 
-+if options.emulator is not None:
-+  if not options.cross_compiling:
-+    # Note that emulator is a list so we have to quote the variable.
-+    gyp_args += ['-Demulator=' + shlex.quote(options.emulator)]
-+  else:
-+    # TODO: perhaps use emulator for tests?
-+    warn('The `--emulator` option has no effect when cross-compiling.')
-+
- if options.use_ninja:
-   gyp_args += ['-f', 'ninja-' + flavor]
- elif flavor == 'win' and sys.platform != 'msys':
-diff --git a/node.gyp b/node.gyp
-index 08cb3f38e8..515b305933 100644
---- a/node.gyp
-+++ b/node.gyp
-@@ -332,6 +332,7 @@
-                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
-                   ],
-                   'action': [
-+                    '<@(emulator)',
-                     '<(node_mksnapshot_exec)',
-                     '--build-snapshot',
-                     '<(node_snapshot_main)',
-@@ -351,6 +352,7 @@
-                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
-                   ],
-                   'action': [
-+                    '<@(emulator)',
-                     '<@(_inputs)',
-                     '<@(_outputs)',
-                   ],
-@@ -1520,6 +1522,7 @@
-                '<(PRODUCT_DIR)/<(node_core_target_name).def',
-              ],
-              'action': [
-+               '<@(emulator)',
-                '<(PRODUCT_DIR)/gen_node_def.exe',
-                '<@(_inputs)',
-                '<@(_outputs)',
-diff --git a/tools/v8_gypfiles/v8.gyp b/tools/v8_gypfiles/v8.gyp
-index ba8b161f0f..d5c90dad50 100644
---- a/tools/v8_gypfiles/v8.gyp
-+++ b/tools/v8_gypfiles/v8.gyp
-@@ -99,6 +99,7 @@
-             '<@(torque_outputs_inc)',
-           ],
-           'action': [
-+            '<@(emulator)',
-             '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
-             '-o', '<(SHARED_INTERMEDIATE_DIR)/torque-generated',
-             '-v8-root', '<(V8_ROOT)',
-@@ -219,6 +220,7 @@
-           'action': [
-             '<(python)',
-             '<(V8_ROOT)/tools/run.py',
-+            '<@(emulator)',
-             '<@(_inputs)',
-             '<@(_outputs)',
-           ],
-@@ -442,6 +444,7 @@
-              }],
-           ],
-           'action': [
-+            '<@(emulator)',
-             '>@(_inputs)',
-             '>@(mksnapshot_flags)',
-           ],
-@@ -1577,6 +1580,7 @@
-           'action': [
-             '<(python)',
-             '<(V8_ROOT)/tools/run.py',
-+            '<@(emulator)',
-             '<@(_inputs)',
-             '<@(_outputs)',
-           ],
--- 
-2.44.1
-
diff --git a/pkgs/development/web/nodejs/configure-emulator.patch b/pkgs/development/web/nodejs/configure-emulator.patch
deleted file mode 100644
index d1462f374d7e..000000000000
--- a/pkgs/development/web/nodejs/configure-emulator.patch
+++ /dev/null
@@ -1,146 +0,0 @@
-From 999d918bc8fefec1752243743a47c0ce5380bcec Mon Sep 17 00:00:00 2001
-From: Ivan Trubach <mr.trubach@icloud.com>
-Date: Wed, 17 Jul 2024 10:16:02 +0300
-Subject: [PATCH] build: support setting an emulator from configure script
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-V8’s JIT infrastructure requires binaries such as mksnapshot to be run
-during the build. However, these binaries must have the same bit-width
-as the host platform (e.g. a x86_64 build platform targeting ARMv6 needs
-to produce a 32-bit binary).
-
-To work around this issue, allow building the binaries for the host
-platform and running them on the build platform with an emulator.
-
-Based on Buildroot’s nodejs-src 0001-add-qemu-wrapper-support.patch.
-https://gitlab.com/buildroot.org/buildroot/-/blob/c1d5eada4d4db9eeaa1c44dd1dea95a67c8a70ca/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch
-
-Upstream: https://github.com/nodejs/node/pull/53899
----
- common.gypi              |  1 +
- configure.py             | 14 ++++++++++++++
- node.gyp                 |  4 ++++
- tools/v8_gypfiles/v8.gyp |  4 ++++
- 4 files changed, 23 insertions(+)
-
-diff --git a/common.gypi b/common.gypi
-index 154bbf2a0d..54d2afe3b3 100644
---- a/common.gypi
-+++ b/common.gypi
-@@ -13,6 +13,7 @@
-     'enable_pgo_generate%': '0',
-     'enable_pgo_use%': '0',
-     'python%': 'python',
-+    'emulator%': [],
- 
-     'node_shared%': 'false',
-     'force_dynamic_crt%': 0,
-diff --git a/configure.py b/configure.py
-index f7e3310723..f7c7acdf4f 100755
---- a/configure.py
-+++ b/configure.py
-@@ -112,6 +112,12 @@ parser.add_argument('--dest-cpu',
-     choices=valid_arch,
-     help=f"CPU architecture to build for ({', '.join(valid_arch)})")
- 
-+parser.add_argument('--emulator',
-+    action='store',
-+    dest='emulator',
-+    default=None,
-+    help='emulator command that can run executables built for the target system')
-+
- parser.add_argument('--cross-compiling',
-     action='store_true',
-     dest='cross_compiling',
-@@ -2276,6 +2282,14 @@ if flavor == 'win' and python.lower().endswith('.exe'):
- # will fail to run python scripts.
- gyp_args += ['-Dpython=' + python]
- 
-+if options.emulator is not None:
-+  if not options.cross_compiling:
-+    # Note that emulator is a list so we have to quote the variable.
-+    gyp_args += ['-Demulator=' + shlex.quote(options.emulator)]
-+  else:
-+    # TODO: perhaps use emulator for tests?
-+    warn('The `--emulator` option has no effect when cross-compiling.')
-+
- if options.use_ninja:
-   gyp_args += ['-f', 'ninja-' + flavor]
- elif flavor == 'win' and sys.platform != 'msys':
-diff --git a/node.gyp b/node.gyp
-index 9617596760..439c76aca6 100644
---- a/node.gyp
-+++ b/node.gyp
-@@ -703,6 +703,7 @@
-                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
-                   ],
-                   'action': [
-+                    '<@(emulator)',
-                     '<(node_mksnapshot_exec)',
-                     '--build-snapshot',
-                     '<(node_snapshot_main)',
-@@ -722,6 +723,7 @@
-                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
-                   ],
-                   'action': [
-+                    '<@(emulator)',
-                     '<@(_inputs)',
-                     '<@(_outputs)',
-                   ],
-@@ -1010,6 +1012,7 @@
-             '<(SHARED_INTERMEDIATE_DIR)/node_javascript.cc',
-           ],
-           'action': [
-+            '<@(emulator)',
-             '<(node_js2c_exec)',
-             '<@(_outputs)',
-             'lib',
-@@ -1477,6 +1480,7 @@
-                '<(PRODUCT_DIR)/<(node_core_target_name).def',
-              ],
-              'action': [
-+               '<@(emulator)',
-                '<(PRODUCT_DIR)/gen_node_def.exe',
-                '<@(_inputs)',
-                '<@(_outputs)',
-diff --git a/tools/v8_gypfiles/v8.gyp b/tools/v8_gypfiles/v8.gyp
-index d65a5c268e..5cd6c36b86 100644
---- a/tools/v8_gypfiles/v8.gyp
-+++ b/tools/v8_gypfiles/v8.gyp
-@@ -112,6 +112,7 @@
-             '<@(torque_outputs_inc)',
-           ],
-           'action': [
-+            '<@(emulator)',
-             '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
-             '-o', '<(SHARED_INTERMEDIATE_DIR)/torque-generated',
-             '-v8-root', '<(V8_ROOT)',
-@@ -232,6 +233,7 @@
-           'action': [
-             '<(python)',
-             '<(V8_ROOT)/tools/run.py',
-+            '<@(emulator)',
-             '<@(_inputs)',
-             '<@(_outputs)',
-           ],
-@@ -453,6 +455,7 @@
-              }],
-           ],
-           'action': [
-+            '<@(emulator)',
-             '>@(_inputs)',
-             '>@(mksnapshot_flags)',
-           ],
-@@ -1842,6 +1845,7 @@
-           'action': [
-             '<(python)',
-             '<(V8_ROOT)/tools/run.py',
-+            '<@(emulator)',
-             '<@(_inputs)',
-             '<@(_outputs)',
-           ],
--- 
-2.44.1
-
diff --git a/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation-node19.patch b/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation-node19.patch
deleted file mode 100644
index 5d56af784973..000000000000
--- a/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation-node19.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Disable v8 system instrumentation on Darwin
-
-On Darwin, the v8 system instrumentation requires the header "os/signpost.h"
-which is available since apple_sdk 11+. See: https://github.com/nodejs/node/issues/39584
-
---- old/tools/v8_gypfiles/features.gypi
-+++ new/tools/v8_gypfiles/features.gypi
-@@ -62,7 +62,7 @@
-       }, {
-         'is_component_build': 0,
-       }],
--      ['OS == "win" or OS == "mac"', {
-+      ['OS == "win"', {
-         # Sets -DENABLE_SYSTEM_INSTRUMENTATION. Enables OS-dependent event tracing
-         'v8_enable_system_instrumentation': 1,
-       }, {
diff --git a/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation.patch b/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation.patch
deleted file mode 100644
index 63e9107b33d0..000000000000
--- a/pkgs/development/web/nodejs/disable-darwin-v8-system-instrumentation.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Disable v8 system instrumentation on Darwin
-
-On Darwin, the v8 system instrumentation requires the header "os/signpost.h"
-which is available since apple_sdk 11+. See: https://github.com/nodejs/node/issues/39584
-
---- old/tools/v8_gypfiles/features.gypi
-+++ new/tools/v8_gypfiles/features.gypi
-@@ -62,7 +62,7 @@
-       }, {
-         'is_component_build': 0,
-       }],
--      ['OS == "win" or OS == "mac"', {
-+      ['OS == "win"', {
-         # Sets -DSYSTEM_INSTRUMENTATION. Enables OS-dependent event tracing
-         'v8_enable_system_instrumentation': 1,
-       }, {
diff --git a/pkgs/development/web/nodejs/fix-npm-patch-paths.sh b/pkgs/development/web/nodejs/fix-npm-patch-paths.sh
index 5f57032807c7..cd5d5c15cd4a 100755
--- a/pkgs/development/web/nodejs/fix-npm-patch-paths.sh
+++ b/pkgs/development/web/nodejs/fix-npm-patch-paths.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p gnused
 
-sed -i "s| a/node_modules| a/deps/npm/node_modules|" node-npm-build-npm-package-logic.patch
-sed -i "s| b/node_modules| b/deps/npm/node_modules|" node-npm-build-npm-package-logic.patch
-sed -i "s| a/workspaces| a/deps/npm/node_modules/@npmcli|" node-npm-build-npm-package-logic.patch
-sed -i "s| b/workspaces| b/deps/npm/node_modules/@npmcli|" node-npm-build-npm-package-logic.patch
+sed -i "s| a/node_modules| a/deps/npm/node_modules|" patches/node-npm-build-npm-package-logic.patch
+sed -i "s| b/node_modules| b/deps/npm/node_modules|" patches/node-npm-build-npm-package-logic.patch
+sed -i "s| a/workspaces| a/deps/npm/node_modules/@npmcli|" patches/node-npm-build-npm-package-logic.patch
+sed -i "s| b/workspaces| b/deps/npm/node_modules/@npmcli|" patches/node-npm-build-npm-package-logic.patch
diff --git a/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch b/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
deleted file mode 100644
index fa499c6491c7..000000000000
--- a/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Add missing import statement for gyp-patches.nix.
-
---- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-+++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-@@ -25,6 +25,7 @@
- import os
- import re
- import subprocess
-+import sys
- import gyp
- import gyp.common
- import gyp.xcode_emulation
-
---- a/tools/gyp/pylib/gyp/generator/make.py
-+++ b/tools/gyp/pylib/gyp/generator/make.py
-@@ -25,6 +25,7 @@
- import os
- import re
- import subprocess
-+import sys
- import gyp
- import gyp.common
- import gyp.xcode_emulation
-
diff --git a/pkgs/development/web/nodejs/gyp-patches-v22-import-sys.patch b/pkgs/development/web/nodejs/gyp-patches-v22-import-sys.patch
deleted file mode 100644
index 4f1abea901c0..000000000000
--- a/pkgs/development/web/nodejs/gyp-patches-v22-import-sys.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-For some reason Node.js v22 has two different GYP versions vendored, and
-only one of them contains `import sys`.
-
---- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-+++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-@@ -25,6 +25,7 @@
- import os
- import re
- import subprocess
-+import sys
- import gyp
- import gyp.common
- import gyp.xcode_emulation
-
diff --git a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
deleted file mode 100644
index a24ab07a3d80..000000000000
--- a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
+++ /dev/null
@@ -1,95 +0,0 @@
-This patch is based off of npm tag v9.1.5.
-
-This introduces fixes for 4 issues:
-
-1. When node-gyp is included as a dependency in a project, any scripts that run it will not use the copy included in Node. This is problematic because we patch node-gyp to work without xcbuild on Darwin, leading to these packages failing to build with a sandbox on Darwin.
-2. When a Git dependency contains install scripts, it has to be built just like any other package. Thus, we need to patch shebangs appropriately, just like in npmConfigHook.
-3. We get useless warnings that clog up logs when using a v1 lockfile, so we silence them.
-4. npm looks at a hidden lockfile to determine if files have binaries to link into `node_modules/.bin`. When using a v1 lockfile offline, this lockfile does not contain enough info, leading to binaries for packages such as Webpack not being available to scripts. We used to work around this by making npm ignore the hidden lockfile by creating a file, but now we just disable the code path entirely.
-
-To update:
-1. Run `git diff` from an npm checkout
-2. Run `fix-npm-patch-paths.sh`
-3. Include/update this frontmatter, please!
-
-diff --git a/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js b/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
-index c59c270d9..98785192f 100644
---- a/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
-+++ b/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
-@@ -12,7 +12,10 @@ const setPATH = (projectPath, binPaths, env) => {
-     .reduce((set, p) => set.concat(p.filter(concatted => !set.includes(concatted))), [])
-     .join(delimiter)
- 
--  const pathArr = []
-+  // Ensure when using buildNpmPackage hooks that Node.js'
-+  // bundled copy of node-gyp is used, instead of any copy
-+  // pulled in as a dependency.
-+  const pathArr = process.env['NIX_NODEJS_BUILDNPMPACKAGE'] ? [nodeGypPath, PATH] : [];
-   if (binPaths) {
-     pathArr.push(...binPaths)
-   }
-@@ -26,7 +29,8 @@ const setPATH = (projectPath, binPaths, env) => {
-     pp = p
-     p = dirname(p)
-   } while (p !== pp)
--  pathArr.push(nodeGypPath, PATH)
-+  if (!process.env['NIX_NODEJS_BUILDNPMPACKAGE']) { pathArr.push(nodeGypPath, PATH) }
-+
- 
-   const pathVal = pathArr.join(delimiter)
- 
-diff --git a/deps/npm/node_modules/pacote/lib/git.js b/deps/npm/node_modules/pacote/lib/git.js
-index 1fa8b1f96..a026bb50d 100644
---- a/deps/npm/node_modules/pacote/lib/git.js
-+++ b/deps/npm/node_modules/pacote/lib/git.js
-@@ -188,6 +188,24 @@ class GitFetcher extends Fetcher {
-       }
-       noPrepare.push(this.resolved)
- 
-+      if (process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
-+        const spawn = require('@npmcli/promise-spawn')
-+
-+        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', 'npm ' + args + ` $npm${cmd}Flags "$\{npm${cmd}FlagsArray[@]}" $npmFlags "$\{npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
-+        const patchShebangs = () => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs node_modules'], { cwd: dir })
-+
-+        // the DirFetcher will do its own preparation to run the prepare scripts
-+        // All we have to do is put the deps in place so that it can succeed.
-+        //
-+        // We ignore this.npmConfig to maintain an environment that's as close
-+        // to the rest of the build as possible.
-+        return spawn('bash', ['-c', '$prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]'], { cwd: dir })
-+        .then(() => npmWithNixFlags('ci --ignore-scripts', 'Install'))
-+        .then(patchShebangs)
-+        .then(() => npmWithNixFlags('rebuild', 'Rebuild'))
-+        .then(patchShebangs)
-+      }
-+
-       // the DirFetcher will do its own preparation to run the prepare scripts
-       // All we have to do is put the deps in place so that it can succeed.
-       return npm(
-diff --git a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
-index 2ea66ac33..25e671318 100644
---- a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
-+++ b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
-@@ -740,7 +740,7 @@ This is a one-time fix-up, please be patient...
-           node.package = { ...mani, _id: `${mani.name}@${mani.version}` }
-         } catch (er) {
-           const warning = `Could not fetch metadata for ${name}@${id}`
--          log.warn(heading, warning, er)
-+          if (!process.env['NIX_NODEJS_BUILDNPMPACKAGE']) { log.warn(heading, warning, er) }
-         }
-         this.finishTracker(t)
-       })
-diff --git a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
-index 6c3f917c6..ec21d2cc4 100644
---- a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
-+++ b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
-@@ -147,7 +147,7 @@ module.exports = cls => class ActualLoader extends cls {
-       this[_actualTree].assertRootOverrides()
- 
-       // if forceActual is set, don't even try the hidden lockfile
--      if (!forceActual) {
-+      if (!forceActual && !process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
-         // Note: hidden lockfile will be rejected if it's not the latest thing
-         // in the folder, or if any of the entries in the hidden lockfile are
-         // missing.
diff --git a/pkgs/development/web/nodejs/patches/bin-sh-node-run-v22.patch b/pkgs/development/web/nodejs/patches/bin-sh-node-run-v22.patch
new file mode 100644
index 000000000000..3fd142a3e440
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/bin-sh-node-run-v22.patch
@@ -0,0 +1,14 @@
+Fixes test/parallel/test-node-run.js subtest.
+
+Note that this techinically depends on an impurity during build, see
+also https://github.com/NixOS/nix/issues/6081. Currently stdenv allows
+/bin/sh as an impure host dependency on Darwin, so we are guaranteed to
+have it to certain degree, although it is very hacky.
+
+--- a/test/fixtures/run-script/node_modules/.bin/positional-args
++++ b/test/fixtures/run-script/node_modules/.bin/positional-args
+@@ -1,3 +1,3 @@
+-#!/bin/bash
++#!/bin/sh
+ echo "Arguments: '$@'"
+ echo "The total number of arguments are: $#"
diff --git a/pkgs/development/web/nodejs/patches/bypass-darwin-xcrun-node16.patch b/pkgs/development/web/nodejs/patches/bypass-darwin-xcrun-node16.patch
new file mode 100644
index 000000000000..ba998c0510be
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/bypass-darwin-xcrun-node16.patch
@@ -0,0 +1,76 @@
+Avoids needing xcrun or xcodebuild in PATH for native package builds
+
+--- a/tools/gyp/pylib/gyp/xcode_emulation.py
++++ b/tools/gyp/pylib/gyp/xcode_emulation.py
+@@ -522,7 +522,13 @@ class XcodeSettings:
+         # Since the CLT has no SDK paths anyway, returning None is the
+         # most sensible route and should still do the right thing.
+         try:
+-            return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
++            #return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
++            return {
++                "--show-sdk-platform-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform",
++                "--show-sdk-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk",
++                "--show-sdk-build-version": "19A547",
++                "--show-sdk-version": "10.15"
++            }[infoitem]
+         except GypError:
+             pass
+ 
+@@ -1499,7 +1505,8 @@ def XcodeVersion():
+     version = ""
+     build = ""
+     try:
+-        version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
++        #version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
++        version_list = []
+         # In some circumstances xcodebuild exits 0 but doesn't return
+         # the right results; for example, a user on 10.7 or 10.8 with
+         # a bogus path set via xcode-select
+@@ -1510,7 +1517,8 @@ def XcodeVersion():
+         version = version_list[0].split()[-1]  # Last word on first line
+         build = version_list[-1].split()[-1]  # Last word on last line
+     except GypError:  # Xcode not installed so look for XCode Command Line Tools
+-        version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
++        #version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
++        version = "11.0.0.0.1.1567737322"
+         if not version:
+             raise GypError("No Xcode or CLT version detected!")
+     # Be careful to convert "4.2.3" to "0423" and "11.0.0" to "1100":
+--- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
++++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
+@@ -522,7 +522,13 @@ class XcodeSettings:
+         # Since the CLT has no SDK paths anyway, returning None is the
+         # most sensible route and should still do the right thing.
+         try:
+-            return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
++            #return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
++            return {
++                "--show-sdk-platform-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform",
++                "--show-sdk-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk",
++                "--show-sdk-build-version": "19A547",
++                "--show-sdk-version": "10.15"
++            }[infoitem]
+         except GypError:
+             pass
+ 
+@@ -1499,7 +1505,8 @@ def XcodeVersion():
+     version = ""
+     build = ""
+     try:
+-        version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
++        #version_list = GetStdoutQuiet(["xcodebuild", "-version"]).splitlines()
++        version_list = []
+         # In some circumstances xcodebuild exits 0 but doesn't return
+         # the right results; for example, a user on 10.7 or 10.8 with
+         # a bogus path set via xcode-select
+@@ -1510,7 +1517,8 @@ def XcodeVersion():
+         version = version_list[0].split()[-1]  # Last word on first line
+         build = version_list[-1].split()[-1]  # Last word on last line
+     except GypError:  # Xcode not installed so look for XCode Command Line Tools
+-        version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
++        #version = CLTVersion()  # macOS Catalina returns 11.0.0.0.1.1567737322
++        version = "11.0.0.0.1.1567737322"
+         if not version:
+             raise GypError("No Xcode or CLT version detected!")
+     # Be careful to convert "4.2.3" to "0423" and "11.0.0" to "1100":
diff --git a/pkgs/development/web/nodejs/patches/configure-armv6-vfpv2.patch b/pkgs/development/web/nodejs/patches/configure-armv6-vfpv2.patch
new file mode 100644
index 000000000000..0bb7c8160249
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/configure-armv6-vfpv2.patch
@@ -0,0 +1,15 @@
+Allows ARM FPU to be set to vfpv2, e.g. for Raspberry Pi.
+
+See https://github.com/nodejs/node/issues/44357#issuecomment-1235821878
+
+--- a/configure.py
++++ b/configure.py
+@@ -50,7 +50,7 @@
+ valid_arch = ('arm', 'arm64', 'ia32', 'mips', 'mipsel', 'mips64el', 'ppc',
+               'ppc64', 'x64', 'x86', 'x86_64', 's390x', 'riscv64', 'loong64')
+ valid_arm_float_abi = ('soft', 'softfp', 'hard')
+-valid_arm_fpu = ('vfp', 'vfpv3', 'vfpv3-d16', 'neon')
++valid_arm_fpu = ('vfp', 'vfpv2', 'vfpv3', 'vfpv3-d16', 'neon')
+ valid_mips_arch = ('loongson', 'r1', 'r2', 'r6', 'rx')
+ valid_mips_fpu = ('fp32', 'fp64', 'fpxx')
+ valid_mips_float_abi = ('soft', 'hard')
diff --git a/pkgs/development/web/nodejs/patches/configure-emulator-node18.patch b/pkgs/development/web/nodejs/patches/configure-emulator-node18.patch
new file mode 100644
index 000000000000..f7faddb7e005
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/configure-emulator-node18.patch
@@ -0,0 +1,138 @@
+From 4b83f714c821d6d4d2306673ee3a87907cfec80e Mon Sep 17 00:00:00 2001
+From: Ivan Trubach <mr.trubach@icloud.com>
+Date: Fri, 19 Jul 2024 10:45:13 +0300
+Subject: [PATCH] build: support setting an emulator from configure script
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+V8’s JIT infrastructure requires binaries such as mksnapshot to be run
+during the build. However, these binaries must have the same bit-width
+as the host platform (e.g. a x86_64 build platform targeting ARMv6 needs
+to produce a 32-bit binary).
+
+To work around this issue, allow building the binaries for the host
+platform and running them on the build platform with an emulator.
+
+Based on Buildroot’s nodejs-src 0001-add-qemu-wrapper-support.patch.
+https://gitlab.com/buildroot.org/buildroot/-/blob/c1d5eada4d4db9eeaa1c44dd1dea95a67c8a70ca/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch
+
+Upstream: https://github.com/nodejs/node/pull/53899
+---
+ common.gypi              |  1 +
+ configure.py             | 14 ++++++++++++++
+ node.gyp                 |  3 +++
+ tools/v8_gypfiles/v8.gyp |  4 ++++
+ 4 files changed, 22 insertions(+)
+
+diff --git a/common.gypi b/common.gypi
+index ec92c9df4c..6474495ab6 100644
+--- a/common.gypi
++++ b/common.gypi
+@@ -13,6 +13,7 @@
+     'enable_pgo_generate%': '0',
+     'enable_pgo_use%': '0',
+     'python%': 'python',
++    'emulator%': [],
+ 
+     'node_shared%': 'false',
+     'force_dynamic_crt%': 0,
+diff --git a/configure.py b/configure.py
+index 82916748fd..10dc0becbb 100755
+--- a/configure.py
++++ b/configure.py
+@@ -112,6 +112,12 @@ parser.add_argument('--dest-cpu',
+     choices=valid_arch,
+     help=f"CPU architecture to build for ({', '.join(valid_arch)})")
+ 
++parser.add_argument('--emulator',
++    action='store',
++    dest='emulator',
++    default=None,
++    help='emulator command that can run executables built for the target system')
++
+ parser.add_argument('--cross-compiling',
+     action='store_true',
+     dest='cross_compiling',
+@@ -2160,6 +2166,14 @@ write('config.mk', do_not_edit + config_str)
+ gyp_args = ['--no-parallel', '-Dconfiguring_node=1']
+ gyp_args += ['-Dbuild_type=' + config['BUILDTYPE']]
+ 
++if options.emulator is not None:
++  if not options.cross_compiling:
++    # Note that emulator is a list so we have to quote the variable.
++    gyp_args += ['-Demulator=' + shlex.quote(options.emulator)]
++  else:
++    # TODO: perhaps use emulator for tests?
++    warn('The `--emulator` option has no effect when cross-compiling.')
++
+ if options.use_ninja:
+   gyp_args += ['-f', 'ninja-' + flavor]
+ elif flavor == 'win' and sys.platform != 'msys':
+diff --git a/node.gyp b/node.gyp
+index 08cb3f38e8..515b305933 100644
+--- a/node.gyp
++++ b/node.gyp
+@@ -332,6 +332,7 @@
+                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
+                   ],
+                   'action': [
++                    '<@(emulator)',
+                     '<(node_mksnapshot_exec)',
+                     '--build-snapshot',
+                     '<(node_snapshot_main)',
+@@ -351,6 +352,7 @@
+                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
+                   ],
+                   'action': [
++                    '<@(emulator)',
+                     '<@(_inputs)',
+                     '<@(_outputs)',
+                   ],
+@@ -1520,6 +1522,7 @@
+                '<(PRODUCT_DIR)/<(node_core_target_name).def',
+              ],
+              'action': [
++               '<@(emulator)',
+                '<(PRODUCT_DIR)/gen_node_def.exe',
+                '<@(_inputs)',
+                '<@(_outputs)',
+diff --git a/tools/v8_gypfiles/v8.gyp b/tools/v8_gypfiles/v8.gyp
+index ba8b161f0f..d5c90dad50 100644
+--- a/tools/v8_gypfiles/v8.gyp
++++ b/tools/v8_gypfiles/v8.gyp
+@@ -99,6 +99,7 @@
+             '<@(torque_outputs_inc)',
+           ],
+           'action': [
++            '<@(emulator)',
+             '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
+             '-o', '<(SHARED_INTERMEDIATE_DIR)/torque-generated',
+             '-v8-root', '<(V8_ROOT)',
+@@ -219,6 +220,7 @@
+           'action': [
+             '<(python)',
+             '<(V8_ROOT)/tools/run.py',
++            '<@(emulator)',
+             '<@(_inputs)',
+             '<@(_outputs)',
+           ],
+@@ -442,6 +444,7 @@
+              }],
+           ],
+           'action': [
++            '<@(emulator)',
+             '>@(_inputs)',
+             '>@(mksnapshot_flags)',
+           ],
+@@ -1577,6 +1580,7 @@
+           'action': [
+             '<(python)',
+             '<(V8_ROOT)/tools/run.py',
++            '<@(emulator)',
+             '<@(_inputs)',
+             '<@(_outputs)',
+           ],
+-- 
+2.44.1
+
diff --git a/pkgs/development/web/nodejs/patches/configure-emulator.patch b/pkgs/development/web/nodejs/patches/configure-emulator.patch
new file mode 100644
index 000000000000..d1462f374d7e
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/configure-emulator.patch
@@ -0,0 +1,146 @@
+From 999d918bc8fefec1752243743a47c0ce5380bcec Mon Sep 17 00:00:00 2001
+From: Ivan Trubach <mr.trubach@icloud.com>
+Date: Wed, 17 Jul 2024 10:16:02 +0300
+Subject: [PATCH] build: support setting an emulator from configure script
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+V8’s JIT infrastructure requires binaries such as mksnapshot to be run
+during the build. However, these binaries must have the same bit-width
+as the host platform (e.g. a x86_64 build platform targeting ARMv6 needs
+to produce a 32-bit binary).
+
+To work around this issue, allow building the binaries for the host
+platform and running them on the build platform with an emulator.
+
+Based on Buildroot’s nodejs-src 0001-add-qemu-wrapper-support.patch.
+https://gitlab.com/buildroot.org/buildroot/-/blob/c1d5eada4d4db9eeaa1c44dd1dea95a67c8a70ca/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch
+
+Upstream: https://github.com/nodejs/node/pull/53899
+---
+ common.gypi              |  1 +
+ configure.py             | 14 ++++++++++++++
+ node.gyp                 |  4 ++++
+ tools/v8_gypfiles/v8.gyp |  4 ++++
+ 4 files changed, 23 insertions(+)
+
+diff --git a/common.gypi b/common.gypi
+index 154bbf2a0d..54d2afe3b3 100644
+--- a/common.gypi
++++ b/common.gypi
+@@ -13,6 +13,7 @@
+     'enable_pgo_generate%': '0',
+     'enable_pgo_use%': '0',
+     'python%': 'python',
++    'emulator%': [],
+ 
+     'node_shared%': 'false',
+     'force_dynamic_crt%': 0,
+diff --git a/configure.py b/configure.py
+index f7e3310723..f7c7acdf4f 100755
+--- a/configure.py
++++ b/configure.py
+@@ -112,6 +112,12 @@ parser.add_argument('--dest-cpu',
+     choices=valid_arch,
+     help=f"CPU architecture to build for ({', '.join(valid_arch)})")
+ 
++parser.add_argument('--emulator',
++    action='store',
++    dest='emulator',
++    default=None,
++    help='emulator command that can run executables built for the target system')
++
+ parser.add_argument('--cross-compiling',
+     action='store_true',
+     dest='cross_compiling',
+@@ -2276,6 +2282,14 @@ if flavor == 'win' and python.lower().endswith('.exe'):
+ # will fail to run python scripts.
+ gyp_args += ['-Dpython=' + python]
+ 
++if options.emulator is not None:
++  if not options.cross_compiling:
++    # Note that emulator is a list so we have to quote the variable.
++    gyp_args += ['-Demulator=' + shlex.quote(options.emulator)]
++  else:
++    # TODO: perhaps use emulator for tests?
++    warn('The `--emulator` option has no effect when cross-compiling.')
++
+ if options.use_ninja:
+   gyp_args += ['-f', 'ninja-' + flavor]
+ elif flavor == 'win' and sys.platform != 'msys':
+diff --git a/node.gyp b/node.gyp
+index 9617596760..439c76aca6 100644
+--- a/node.gyp
++++ b/node.gyp
+@@ -703,6 +703,7 @@
+                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
+                   ],
+                   'action': [
++                    '<@(emulator)',
+                     '<(node_mksnapshot_exec)',
+                     '--build-snapshot',
+                     '<(node_snapshot_main)',
+@@ -722,6 +723,7 @@
+                     '<(SHARED_INTERMEDIATE_DIR)/node_snapshot.cc',
+                   ],
+                   'action': [
++                    '<@(emulator)',
+                     '<@(_inputs)',
+                     '<@(_outputs)',
+                   ],
+@@ -1010,6 +1012,7 @@
+             '<(SHARED_INTERMEDIATE_DIR)/node_javascript.cc',
+           ],
+           'action': [
++            '<@(emulator)',
+             '<(node_js2c_exec)',
+             '<@(_outputs)',
+             'lib',
+@@ -1477,6 +1480,7 @@
+                '<(PRODUCT_DIR)/<(node_core_target_name).def',
+              ],
+              'action': [
++               '<@(emulator)',
+                '<(PRODUCT_DIR)/gen_node_def.exe',
+                '<@(_inputs)',
+                '<@(_outputs)',
+diff --git a/tools/v8_gypfiles/v8.gyp b/tools/v8_gypfiles/v8.gyp
+index d65a5c268e..5cd6c36b86 100644
+--- a/tools/v8_gypfiles/v8.gyp
++++ b/tools/v8_gypfiles/v8.gyp
+@@ -112,6 +112,7 @@
+             '<@(torque_outputs_inc)',
+           ],
+           'action': [
++            '<@(emulator)',
+             '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
+             '-o', '<(SHARED_INTERMEDIATE_DIR)/torque-generated',
+             '-v8-root', '<(V8_ROOT)',
+@@ -232,6 +233,7 @@
+           'action': [
+             '<(python)',
+             '<(V8_ROOT)/tools/run.py',
++            '<@(emulator)',
+             '<@(_inputs)',
+             '<@(_outputs)',
+           ],
+@@ -453,6 +455,7 @@
+              }],
+           ],
+           'action': [
++            '<@(emulator)',
+             '>@(_inputs)',
+             '>@(mksnapshot_flags)',
+           ],
+@@ -1842,6 +1845,7 @@
+           'action': [
+             '<(python)',
+             '<(V8_ROOT)/tools/run.py',
++            '<@(emulator)',
+             '<@(_inputs)',
+             '<@(_outputs)',
+           ],
+-- 
+2.44.1
+
diff --git a/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation-node19.patch b/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation-node19.patch
new file mode 100644
index 000000000000..5d56af784973
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation-node19.patch
@@ -0,0 +1,16 @@
+Disable v8 system instrumentation on Darwin
+
+On Darwin, the v8 system instrumentation requires the header "os/signpost.h"
+which is available since apple_sdk 11+. See: https://github.com/nodejs/node/issues/39584
+
+--- old/tools/v8_gypfiles/features.gypi
++++ new/tools/v8_gypfiles/features.gypi
+@@ -62,7 +62,7 @@
+       }, {
+         'is_component_build': 0,
+       }],
+-      ['OS == "win" or OS == "mac"', {
++      ['OS == "win"', {
+         # Sets -DENABLE_SYSTEM_INSTRUMENTATION. Enables OS-dependent event tracing
+         'v8_enable_system_instrumentation': 1,
+       }, {
diff --git a/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation.patch b/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation.patch
new file mode 100644
index 000000000000..63e9107b33d0
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/disable-darwin-v8-system-instrumentation.patch
@@ -0,0 +1,16 @@
+Disable v8 system instrumentation on Darwin
+
+On Darwin, the v8 system instrumentation requires the header "os/signpost.h"
+which is available since apple_sdk 11+. See: https://github.com/nodejs/node/issues/39584
+
+--- old/tools/v8_gypfiles/features.gypi
++++ new/tools/v8_gypfiles/features.gypi
+@@ -62,7 +62,7 @@
+       }, {
+         'is_component_build': 0,
+       }],
+-      ['OS == "win" or OS == "mac"', {
++      ['OS == "win"', {
+         # Sets -DSYSTEM_INSTRUMENTATION. Enables OS-dependent event tracing
+         'v8_enable_system_instrumentation': 1,
+       }, {
diff --git a/pkgs/development/web/nodejs/patches/gyp-patches-pre-v22-import-sys.patch b/pkgs/development/web/nodejs/patches/gyp-patches-pre-v22-import-sys.patch
new file mode 100644
index 000000000000..fa499c6491c7
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/gyp-patches-pre-v22-import-sys.patch
@@ -0,0 +1,24 @@
+Add missing import statement for gyp-patches.nix.
+
+--- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
++++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
+@@ -25,6 +25,7 @@
+ import os
+ import re
+ import subprocess
++import sys
+ import gyp
+ import gyp.common
+ import gyp.xcode_emulation
+
+--- a/tools/gyp/pylib/gyp/generator/make.py
++++ b/tools/gyp/pylib/gyp/generator/make.py
+@@ -25,6 +25,7 @@
+ import os
+ import re
+ import subprocess
++import sys
+ import gyp
+ import gyp.common
+ import gyp.xcode_emulation
+
diff --git a/pkgs/development/web/nodejs/patches/gyp-patches-v22-import-sys.patch b/pkgs/development/web/nodejs/patches/gyp-patches-v22-import-sys.patch
new file mode 100644
index 000000000000..4f1abea901c0
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/gyp-patches-v22-import-sys.patch
@@ -0,0 +1,14 @@
+For some reason Node.js v22 has two different GYP versions vendored, and
+only one of them contains `import sys`.
+
+--- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
++++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
+@@ -25,6 +25,7 @@
+ import os
+ import re
+ import subprocess
++import sys
+ import gyp
+ import gyp.common
+ import gyp.xcode_emulation
+
diff --git a/pkgs/development/web/nodejs/patches/node-npm-build-npm-package-logic.patch b/pkgs/development/web/nodejs/patches/node-npm-build-npm-package-logic.patch
new file mode 100644
index 000000000000..a24ab07a3d80
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/node-npm-build-npm-package-logic.patch
@@ -0,0 +1,95 @@
+This patch is based off of npm tag v9.1.5.
+
+This introduces fixes for 4 issues:
+
+1. When node-gyp is included as a dependency in a project, any scripts that run it will not use the copy included in Node. This is problematic because we patch node-gyp to work without xcbuild on Darwin, leading to these packages failing to build with a sandbox on Darwin.
+2. When a Git dependency contains install scripts, it has to be built just like any other package. Thus, we need to patch shebangs appropriately, just like in npmConfigHook.
+3. We get useless warnings that clog up logs when using a v1 lockfile, so we silence them.
+4. npm looks at a hidden lockfile to determine if files have binaries to link into `node_modules/.bin`. When using a v1 lockfile offline, this lockfile does not contain enough info, leading to binaries for packages such as Webpack not being available to scripts. We used to work around this by making npm ignore the hidden lockfile by creating a file, but now we just disable the code path entirely.
+
+To update:
+1. Run `git diff` from an npm checkout
+2. Run `fix-npm-patch-paths.sh`
+3. Include/update this frontmatter, please!
+
+diff --git a/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js b/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
+index c59c270d9..98785192f 100644
+--- a/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
++++ b/deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
+@@ -12,7 +12,10 @@ const setPATH = (projectPath, binPaths, env) => {
+     .reduce((set, p) => set.concat(p.filter(concatted => !set.includes(concatted))), [])
+     .join(delimiter)
+ 
+-  const pathArr = []
++  // Ensure when using buildNpmPackage hooks that Node.js'
++  // bundled copy of node-gyp is used, instead of any copy
++  // pulled in as a dependency.
++  const pathArr = process.env['NIX_NODEJS_BUILDNPMPACKAGE'] ? [nodeGypPath, PATH] : [];
+   if (binPaths) {
+     pathArr.push(...binPaths)
+   }
+@@ -26,7 +29,8 @@ const setPATH = (projectPath, binPaths, env) => {
+     pp = p
+     p = dirname(p)
+   } while (p !== pp)
+-  pathArr.push(nodeGypPath, PATH)
++  if (!process.env['NIX_NODEJS_BUILDNPMPACKAGE']) { pathArr.push(nodeGypPath, PATH) }
++
+ 
+   const pathVal = pathArr.join(delimiter)
+ 
+diff --git a/deps/npm/node_modules/pacote/lib/git.js b/deps/npm/node_modules/pacote/lib/git.js
+index 1fa8b1f96..a026bb50d 100644
+--- a/deps/npm/node_modules/pacote/lib/git.js
++++ b/deps/npm/node_modules/pacote/lib/git.js
+@@ -188,6 +188,24 @@ class GitFetcher extends Fetcher {
+       }
+       noPrepare.push(this.resolved)
+ 
++      if (process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
++        const spawn = require('@npmcli/promise-spawn')
++
++        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', 'npm ' + args + ` $npm${cmd}Flags "$\{npm${cmd}FlagsArray[@]}" $npmFlags "$\{npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
++        const patchShebangs = () => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs node_modules'], { cwd: dir })
++
++        // the DirFetcher will do its own preparation to run the prepare scripts
++        // All we have to do is put the deps in place so that it can succeed.
++        //
++        // We ignore this.npmConfig to maintain an environment that's as close
++        // to the rest of the build as possible.
++        return spawn('bash', ['-c', '$prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]'], { cwd: dir })
++        .then(() => npmWithNixFlags('ci --ignore-scripts', 'Install'))
++        .then(patchShebangs)
++        .then(() => npmWithNixFlags('rebuild', 'Rebuild'))
++        .then(patchShebangs)
++      }
++
+       // the DirFetcher will do its own preparation to run the prepare scripts
+       // All we have to do is put the deps in place so that it can succeed.
+       return npm(
+diff --git a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
+index 2ea66ac33..25e671318 100644
+--- a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
++++ b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
+@@ -740,7 +740,7 @@ This is a one-time fix-up, please be patient...
+           node.package = { ...mani, _id: `${mani.name}@${mani.version}` }
+         } catch (er) {
+           const warning = `Could not fetch metadata for ${name}@${id}`
+-          log.warn(heading, warning, er)
++          if (!process.env['NIX_NODEJS_BUILDNPMPACKAGE']) { log.warn(heading, warning, er) }
+         }
+         this.finishTracker(t)
+       })
+diff --git a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
+index 6c3f917c6..ec21d2cc4 100644
+--- a/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
++++ b/deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
+@@ -147,7 +147,7 @@ module.exports = cls => class ActualLoader extends cls {
+       this[_actualTree].assertRootOverrides()
+ 
+       // if forceActual is set, don't even try the hidden lockfile
+-      if (!forceActual) {
++      if (!forceActual && !process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
+         // Note: hidden lockfile will be rejected if it's not the latest thing
+         // in the folder, or if any of the entries in the hidden lockfile are
+         // missing.
diff --git a/pkgs/development/web/nodejs/patches/revert-arm64-pointer-auth.patch b/pkgs/development/web/nodejs/patches/revert-arm64-pointer-auth.patch
new file mode 100644
index 000000000000..f5827983d7f2
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/revert-arm64-pointer-auth.patch
@@ -0,0 +1,13 @@
+Fixes cross compilation to aarch64-linux by reverting
+https://github.com/nodejs/node/pull/43200
+
+--- old/configure.py
++++ new/configure.py
+@@ -1236,7 +1236,6 @@
+ 
+   # Enable branch protection for arm64
+   if target_arch == 'arm64':
+-    o['cflags']+=['-msign-return-address=all']
+     o['variables']['arm_fpu'] = options.arm_fpu or 'neon'
+ 
+   if options.node_snapshot_main is not None:
diff --git a/pkgs/development/web/nodejs/patches/trap-handler-backport.patch b/pkgs/development/web/nodejs/patches/trap-handler-backport.patch
new file mode 100644
index 000000000000..c562aea3a6e2
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/trap-handler-backport.patch
@@ -0,0 +1,76 @@
+Backport V8_TRAP_HANDLER_SUPPORTED conditional compilation for trap
+handler implementation.
+
+See https://github.com/v8/v8/commit/e7bef8d4cc4f38cc3d5a532fbcc445dc62adc08f
+
+E.g. when cross-compiling from aarch64-linux for x86_64-linux target,
+handler-inside-posix.cc is built on aarch64-linux even though it is not
+supported; see src/trap-handler/trap-handler.h in v8 for (host, target)
+combinations where trap handler is supported.
+
+Note that handler-inside-posix.cc fails to build in the case above.
+
+diff --git a/deps/v8/src/trap-handler/handler-inside-posix.cc b/deps/v8/src/trap-handler/handler-inside-posix.cc
+index e4454c378f..17af3d75dc 100644
+--- a/deps/v8/src/trap-handler/handler-inside-posix.cc
++++ b/deps/v8/src/trap-handler/handler-inside-posix.cc
+@@ -47,6 +47,8 @@ namespace v8 {
+ namespace internal {
+ namespace trap_handler {
+ 
++#if V8_TRAP_HANDLER_SUPPORTED
++
+ #if V8_OS_LINUX
+ #define CONTEXT_REG(reg, REG) &uc->uc_mcontext.gregs[REG_##REG]
+ #elif V8_OS_DARWIN
+@@ -181,6 +183,8 @@ void HandleSignal(int signum, siginfo_t* info, void* context) {
+   // TryHandleSignal modifies context to change where we return to.
+ }
+ 
++#endif
++
+ }  // namespace trap_handler
+ }  // namespace internal
+ }  // namespace v8
+diff --git a/deps/v8/src/trap-handler/handler-inside-win.cc b/deps/v8/src/trap-handler/handler-inside-win.cc
+index fcccc78ee5..3d7a2c416a 100644
+--- a/deps/v8/src/trap-handler/handler-inside-win.cc
++++ b/deps/v8/src/trap-handler/handler-inside-win.cc
+@@ -38,6 +38,8 @@ namespace v8 {
+ namespace internal {
+ namespace trap_handler {
+ 
++#if V8_TRAP_HANDLER_SUPPORTED
++
+ // The below struct needed to access the offset in the Thread Environment Block
+ // to see if the thread local storage for the thread has been allocated yet.
+ //
+@@ -129,6 +131,8 @@ LONG HandleWasmTrap(EXCEPTION_POINTERS* exception) {
+   return EXCEPTION_CONTINUE_SEARCH;
+ }
+ 
++#endif
++
+ }  // namespace trap_handler
+ }  // namespace internal
+ }  // namespace v8
+diff --git a/deps/v8/src/trap-handler/handler-outside-simulator.cc b/deps/v8/src/trap-handler/handler-outside-simulator.cc
+index 179eab0659..5e58719e7f 100644
+--- a/deps/v8/src/trap-handler/handler-outside-simulator.cc
++++ b/deps/v8/src/trap-handler/handler-outside-simulator.cc
+@@ -4,6 +4,9 @@
+ 
+ #include "include/v8config.h"
+ #include "src/trap-handler/trap-handler-simulator.h"
++#include "src/trap-handler/trap-handler.h"
++
++#if V8_TRAP_HANDLER_SUPPORTED
+ 
+ #if V8_OS_DARWIN
+ #define SYMBOL(name) "_" #name
+@@ -35,3 +38,5 @@ asm(
+     SYMBOL(v8_probe_memory_continuation) ":         \n"
+     // If the trap handler continues here, it wrote the landing pad in %rax.
+     "  ret                                          \n");
++
++#endif
diff --git a/pkgs/development/web/nodejs/patches/use-correct-env-in-tests.patch b/pkgs/development/web/nodejs/patches/use-correct-env-in-tests.patch
new file mode 100644
index 000000000000..070d0e1ddfc3
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/use-correct-env-in-tests.patch
@@ -0,0 +1,17 @@
+`/usr/bin/env` is not available.
+
+--- old/test/parallel/test-child-process-default-options.js
++++ new/test/parallel/test-child-process-default-options.js
+@@ -35 +35 @@ if (isWindows) {
+-  child = spawn('/usr/bin/env', [], {});
++  child = spawn('env', [], {});
+--- old/test/parallel/test-child-process-env.js
++++ new/test/parallel/test-child-process-env.js
+@@ -51 +51 @@ if (isWindows) {
+-  child = spawn('/usr/bin/env', [], { env });
++  child = spawn('env', [], { env });
+--- old/test/parallel/test-child-process-exec-env.js
++++ new/test/parallel/test-child-process-exec-env.js
+@@ -47 +47 @@ if (!isWindows) {
+-  child = exec('/usr/bin/env', { env: { 'HELLO': 'WORLD' } }, after);
++  child = exec('env', { env: { 'HELLO': 'WORLD' } }, after);
diff --git a/pkgs/development/web/nodejs/patches/v18-openssl-3.0.14.patch b/pkgs/development/web/nodejs/patches/v18-openssl-3.0.14.patch
new file mode 100644
index 000000000000..b63fb8ad1303
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/v18-openssl-3.0.14.patch
@@ -0,0 +1,24 @@
+diff --git a/test/parallel/test-tls-alpn-server-client.js b/test/parallel/test-tls-alpn-server-client.js
+index 522dd34ad2..3f0ee2a0f9 100644
+--- a/test/parallel/test-tls-alpn-server-client.js
++++ b/test/parallel/test-tls-alpn-server-client.js
+@@ -195,7 +195,8 @@ function TestALPNCallback() {
+ 
+     // Callback picks 2nd preference => undefined => ALPN rejected:
+     assert.strictEqual(results[1].server, undefined);
+-    assert.strictEqual(results[1].client.error.code, 'ECONNRESET');
++    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
++    assert.ok(allowedErrors.includes(results[1].client.error.code), `'${results[1].client.error.code}' was not one of ${allowedErrors}.`);
+ 
+     TestBadALPNCallback();
+   });
+@@ -218,7 +219,8 @@ function TestBadALPNCallback() {
+   runTest(clientsOptions, serverOptions, function(results) {
+     // Callback returns 'http/5' => doesn't match client ALPN => error & reset
+     assert.strictEqual(results[0].server, undefined);
+-    assert.strictEqual(results[0].client.error.code, 'ECONNRESET');
++    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
++    assert.ok(allowedErrors.includes(results[0].client.error.code), `'${results[0].client.error.code}' was not one of ${allowedErrors}.`);
+ 
+     TestALPNOptionsCallback();
+   });
diff --git a/pkgs/development/web/nodejs/revert-arm64-pointer-auth.patch b/pkgs/development/web/nodejs/revert-arm64-pointer-auth.patch
deleted file mode 100644
index f5827983d7f2..000000000000
--- a/pkgs/development/web/nodejs/revert-arm64-pointer-auth.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Fixes cross compilation to aarch64-linux by reverting
-https://github.com/nodejs/node/pull/43200
-
---- old/configure.py
-+++ new/configure.py
-@@ -1236,7 +1236,6 @@
- 
-   # Enable branch protection for arm64
-   if target_arch == 'arm64':
--    o['cflags']+=['-msign-return-address=all']
-     o['variables']['arm_fpu'] = options.arm_fpu or 'neon'
- 
-   if options.node_snapshot_main is not None:
diff --git a/pkgs/development/web/nodejs/trap-handler-backport.patch b/pkgs/development/web/nodejs/trap-handler-backport.patch
deleted file mode 100644
index c562aea3a6e2..000000000000
--- a/pkgs/development/web/nodejs/trap-handler-backport.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-Backport V8_TRAP_HANDLER_SUPPORTED conditional compilation for trap
-handler implementation.
-
-See https://github.com/v8/v8/commit/e7bef8d4cc4f38cc3d5a532fbcc445dc62adc08f
-
-E.g. when cross-compiling from aarch64-linux for x86_64-linux target,
-handler-inside-posix.cc is built on aarch64-linux even though it is not
-supported; see src/trap-handler/trap-handler.h in v8 for (host, target)
-combinations where trap handler is supported.
-
-Note that handler-inside-posix.cc fails to build in the case above.
-
-diff --git a/deps/v8/src/trap-handler/handler-inside-posix.cc b/deps/v8/src/trap-handler/handler-inside-posix.cc
-index e4454c378f..17af3d75dc 100644
---- a/deps/v8/src/trap-handler/handler-inside-posix.cc
-+++ b/deps/v8/src/trap-handler/handler-inside-posix.cc
-@@ -47,6 +47,8 @@ namespace v8 {
- namespace internal {
- namespace trap_handler {
- 
-+#if V8_TRAP_HANDLER_SUPPORTED
-+
- #if V8_OS_LINUX
- #define CONTEXT_REG(reg, REG) &uc->uc_mcontext.gregs[REG_##REG]
- #elif V8_OS_DARWIN
-@@ -181,6 +183,8 @@ void HandleSignal(int signum, siginfo_t* info, void* context) {
-   // TryHandleSignal modifies context to change where we return to.
- }
- 
-+#endif
-+
- }  // namespace trap_handler
- }  // namespace internal
- }  // namespace v8
-diff --git a/deps/v8/src/trap-handler/handler-inside-win.cc b/deps/v8/src/trap-handler/handler-inside-win.cc
-index fcccc78ee5..3d7a2c416a 100644
---- a/deps/v8/src/trap-handler/handler-inside-win.cc
-+++ b/deps/v8/src/trap-handler/handler-inside-win.cc
-@@ -38,6 +38,8 @@ namespace v8 {
- namespace internal {
- namespace trap_handler {
- 
-+#if V8_TRAP_HANDLER_SUPPORTED
-+
- // The below struct needed to access the offset in the Thread Environment Block
- // to see if the thread local storage for the thread has been allocated yet.
- //
-@@ -129,6 +131,8 @@ LONG HandleWasmTrap(EXCEPTION_POINTERS* exception) {
-   return EXCEPTION_CONTINUE_SEARCH;
- }
- 
-+#endif
-+
- }  // namespace trap_handler
- }  // namespace internal
- }  // namespace v8
-diff --git a/deps/v8/src/trap-handler/handler-outside-simulator.cc b/deps/v8/src/trap-handler/handler-outside-simulator.cc
-index 179eab0659..5e58719e7f 100644
---- a/deps/v8/src/trap-handler/handler-outside-simulator.cc
-+++ b/deps/v8/src/trap-handler/handler-outside-simulator.cc
-@@ -4,6 +4,9 @@
- 
- #include "include/v8config.h"
- #include "src/trap-handler/trap-handler-simulator.h"
-+#include "src/trap-handler/trap-handler.h"
-+
-+#if V8_TRAP_HANDLER_SUPPORTED
- 
- #if V8_OS_DARWIN
- #define SYMBOL(name) "_" #name
-@@ -35,3 +38,5 @@ asm(
-     SYMBOL(v8_probe_memory_continuation) ":         \n"
-     // If the trap handler continues here, it wrote the landing pad in %rax.
-     "  ret                                          \n");
-+
-+#endif
diff --git a/pkgs/development/web/nodejs/use-correct-env-in-tests.patch b/pkgs/development/web/nodejs/use-correct-env-in-tests.patch
deleted file mode 100644
index 070d0e1ddfc3..000000000000
--- a/pkgs/development/web/nodejs/use-correct-env-in-tests.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-`/usr/bin/env` is not available.
-
---- old/test/parallel/test-child-process-default-options.js
-+++ new/test/parallel/test-child-process-default-options.js
-@@ -35 +35 @@ if (isWindows) {
--  child = spawn('/usr/bin/env', [], {});
-+  child = spawn('env', [], {});
---- old/test/parallel/test-child-process-env.js
-+++ new/test/parallel/test-child-process-env.js
-@@ -51 +51 @@ if (isWindows) {
--  child = spawn('/usr/bin/env', [], { env });
-+  child = spawn('env', [], { env });
---- old/test/parallel/test-child-process-exec-env.js
-+++ new/test/parallel/test-child-process-exec-env.js
-@@ -47 +47 @@ if (!isWindows) {
--  child = exec('/usr/bin/env', { env: { 'HELLO': 'WORLD' } }, after);
-+  child = exec('env', { env: { 'HELLO': 'WORLD' } }, after);
diff --git a/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch b/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch
deleted file mode 100644
index b63fb8ad1303..000000000000
--- a/pkgs/development/web/nodejs/v18-openssl-3.0.14.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/test/parallel/test-tls-alpn-server-client.js b/test/parallel/test-tls-alpn-server-client.js
-index 522dd34ad2..3f0ee2a0f9 100644
---- a/test/parallel/test-tls-alpn-server-client.js
-+++ b/test/parallel/test-tls-alpn-server-client.js
-@@ -195,7 +195,8 @@ function TestALPNCallback() {
- 
-     // Callback picks 2nd preference => undefined => ALPN rejected:
-     assert.strictEqual(results[1].server, undefined);
--    assert.strictEqual(results[1].client.error.code, 'ECONNRESET');
-+    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
-+    assert.ok(allowedErrors.includes(results[1].client.error.code), `'${results[1].client.error.code}' was not one of ${allowedErrors}.`);
- 
-     TestBadALPNCallback();
-   });
-@@ -218,7 +219,8 @@ function TestBadALPNCallback() {
-   runTest(clientsOptions, serverOptions, function(results) {
-     // Callback returns 'http/5' => doesn't match client ALPN => error & reset
-     assert.strictEqual(results[0].server, undefined);
--    assert.strictEqual(results[0].client.error.code, 'ECONNRESET');
-+    const allowedErrors = ['ECONNRESET', 'ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL'];
-+    assert.ok(allowedErrors.includes(results[0].client.error.code), `'${results[0].client.error.code}' was not one of ${allowedErrors}.`);
- 
-     TestALPNOptionsCallback();
-   });
diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 811c0646959e..6c76a0c3dbcf 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -18,7 +18,7 @@ let
   };
 
   gypPatches = callPackage ./gyp-patches.nix { } ++ [
-    ./gyp-patches-pre-v22-import-sys.patch
+    ./patches/gyp-patches-pre-v22-import-sys.patch
   ];
 in
 buildNodejs {
@@ -26,15 +26,15 @@ buildNodejs {
   version = "18.20.4";
   sha256 = "sha256-p2x+oblq62ljoViAYmDICUtiRNZKaWUp0CBUe5qVyio=";
   patches = [
-    ./configure-emulator-node18.patch
-    ./configure-armv6-vfpv2.patch
-    ./disable-darwin-v8-system-instrumentation.patch
-    ./bypass-darwin-xcrun-node16.patch
-    ./revert-arm64-pointer-auth.patch
-    ./node-npm-build-npm-package-logic.patch
-    ./trap-handler-backport.patch
-    ./use-correct-env-in-tests.patch
-    ./v18-openssl-3.0.14.patch
+    ./patches/configure-emulator-node18.patch
+    ./patches/configure-armv6-vfpv2.patch
+    ./patches/disable-darwin-v8-system-instrumentation.patch
+    ./patches/bypass-darwin-xcrun-node16.patch
+    ./patches/revert-arm64-pointer-auth.patch
+    ./patches/node-npm-build-npm-package-logic.patch
+    ./patches/trap-handler-backport.patch
+    ./patches/use-correct-env-in-tests.patch
+    ./patches/v18-openssl-3.0.14.patch
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
       hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
@@ -42,7 +42,7 @@ buildNodejs {
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/87598d4b63ef2c827a2bebdfa0f1540c35718519.patch";
       hash = "sha256-JJi8z9aaWnu/y3nZGOSUfeNzNSCYzD9dzoHXaGkeaEA=";
-      includes = ["test/common/assertSnapshot.js"];
+      includes = [ "test/common/assertSnapshot.js" ];
     })
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/d0a6b605fba6cd69a82e6f12ff0363eef8fe1ee9.patch";
diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 1aa0fbf72e8d..3ba21585d5a8 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -7,7 +7,7 @@ let
   };
 
   gypPatches = callPackage ./gyp-patches.nix { } ++ [
-    ./gyp-patches-pre-v22-import-sys.patch
+    ./patches/gyp-patches-pre-v22-import-sys.patch
   ];
 in
 buildNodejs {
@@ -15,12 +15,12 @@ buildNodejs {
   version = "20.16.0";
   sha256 = "cd6c8fc3ff2606aadbc7155db6f7e77247d2d0065ac18e2f7f049095584b8b46";
   patches = [
-    ./configure-emulator.patch
-    ./configure-armv6-vfpv2.patch
-    ./disable-darwin-v8-system-instrumentation-node19.patch
-    ./bypass-darwin-xcrun-node16.patch
-    ./node-npm-build-npm-package-logic.patch
-    ./use-correct-env-in-tests.patch
+    ./patches/configure-emulator.patch
+    ./patches/configure-armv6-vfpv2.patch
+    ./patches/disable-darwin-v8-system-instrumentation-node19.patch
+    ./patches/bypass-darwin-xcrun-node16.patch
+    ./patches/node-npm-build-npm-package-logic.patch
+    ./patches/use-correct-env-in-tests.patch
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/87598d4b63ef2c827a2bebdfa0f1540c35718519.patch";
       hash = "sha256-efRJ2nN9QXaT91SQTB+ESkHvXtBq30Cb9BEDEZU9M/8=";
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 40aadb1f583d..267f3be6851c 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -7,7 +7,7 @@ let
   };
 
   gypPatches = callPackage ./gyp-patches.nix { } ++ [
-    ./gyp-patches-v22-import-sys.patch
+    ./patches/gyp-patches-v22-import-sys.patch
   ];
 in
 buildNodejs {
@@ -15,13 +15,13 @@ buildNodejs {
   version = "22.5.1";
   sha256 = "924f381a32cf26b6bedbe95feedde348450f4fd321283d3bf3f7965aa45ce831";
   patches = [
-    ./configure-emulator.patch
-    ./configure-armv6-vfpv2.patch
-    ./disable-darwin-v8-system-instrumentation-node19.patch
-    ./bypass-darwin-xcrun-node16.patch
-    ./node-npm-build-npm-package-logic.patch
-    ./use-correct-env-in-tests.patch
-    ./bin-sh-node-run-v22.patch
+    ./patches/configure-emulator.patch
+    ./patches/configure-armv6-vfpv2.patch
+    ./patches/disable-darwin-v8-system-instrumentation-node19.patch
+    ./patches/bypass-darwin-xcrun-node16.patch
+    ./patches/node-npm-build-npm-package-logic.patch
+    ./patches/use-correct-env-in-tests.patch
+    ./patches/bin-sh-node-run-v22.patch
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/d0a6b605fba6cd69a82e6f12ff0363eef8fe1ee9.patch";
       hash = "sha256-TfYal/PikRZHL6zpAlC3SmkYXCe+/8Gs83dLX/X/P/k=";
