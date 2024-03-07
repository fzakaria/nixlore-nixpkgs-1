From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retdec: split outputs, better platform support, and general cleanup.
Date: Thu, 07 Mar 2024 05:28:28 +0000
Message-ID: <293962.patch.bdd9c9b074b1@nixpkgs.nixlore.dev>
In-Reply-To: <293962@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962/commits/bdd9c9b074b15d3ca2da4a7479f7693a38444d63
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also restores the retdec/retdec.full split by extracting the static
yara patterns. these are not needed for the majority of use-cases.

the main "out" output is now 300MB uncompressed (down from 1.6GB). "lib"
and "dev" outputs are also provided to support retdec's use as a
library, available since 5.0.

add patch to fix compilation and tests on aarch64 platforms.
---
 pkgs/by-name/re/retdec/fix-long-double.patch |  64 +++++++++
 pkgs/by-name/re/retdec/package.nix           | 131 ++++++++++++++-----
 2 files changed, 161 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/re/retdec/fix-long-double.patch

diff --git a/pkgs/by-name/re/retdec/fix-long-double.patch b/pkgs/by-name/re/retdec/fix-long-double.patch
new file mode 100644
index 000000000000..1f30fe721e20
--- /dev/null
+++ b/pkgs/by-name/re/retdec/fix-long-double.patch
@@ -0,0 +1,64 @@
+From 93233e79a0b14e6aeeee6b117a1c93feba88577b Mon Sep 17 00:00:00 2001
+From: rina <k@rina.fyi>
+Date: Fri, 8 Mar 2024 17:00:07 +1000
+Subject: [PATCH] fix get10Byte on platforms where long double is >80 bits.
+
+for platforms with a non 80-bit "long double" type, we
+change get10ByteImpl to reduce to double then use the
+language's conversion to long double.
+
+this handles both where long double is smaller and greater
+than 80 bits, though only 64 bits of precision are preserved.
+
+this fixes the tests on aarch64 platforms.
+---
+ src/utils/byte_value_storage.cpp | 7 ++++++-
+ src/utils/system.cpp             | 8 +++++---
+ 2 files changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/src/utils/byte_value_storage.cpp b/src/utils/byte_value_storage.cpp
+index c16e7425e..bc8f6afc3 100644
+--- a/src/utils/byte_value_storage.cpp
++++ b/src/utils/byte_value_storage.cpp
+@@ -1019,7 +1019,12 @@ bool ByteValueStorage::get10ByteImpl(
+ 	{
+ 		std::vector<std::uint8_t> d8;
+ 		double10ToDouble8(d8, data);
+-		memcpy(&res, d8.data(), d8.size());
++
++		double d8res = 0;
++		static_assert(sizeof(double) == 8);
++
++		memcpy(&d8res, d8.data(), d8.size());
++		res = d8res;
+ 	}
+ 
+ 	return true;
+diff --git a/src/utils/system.cpp b/src/utils/system.cpp
+index 669d2d8f0..6721a6821 100644
+--- a/src/utils/system.cpp
++++ b/src/utils/system.cpp
+@@ -7,6 +7,8 @@
+ #include "retdec/utils/os.h"
+ #include "retdec/utils/system.h"
+ 
++#include <cfloat>
++
+ namespace retdec {
+ namespace utils {
+ 
+@@ -22,11 +24,11 @@ bool isLittleEndian() {
+ }
+ 
+ /**
+-* @brief Finds out if the runtime system supports <tt>long double</tt> (at least
+-*        10 bytes long).
++* @brief Finds out if the runtime system supports 80-bit <tt>long double</tt>
++*        (exactly 10 bytes long).
+ */
+ bool systemHasLongDouble() {
+-	return sizeof(long double) >= 10;
++	return sizeof(long double) >= 10 && (LDBL_MANT_DIG == 64);
+ }
+ 
+ } // namespace utils
diff --git a/pkgs/by-name/re/retdec/package.nix b/pkgs/by-name/re/retdec/package.nix
index c562479eb052..59f1865f0c47 100644
--- a/pkgs/by-name/re/retdec/package.nix
+++ b/pkgs/by-name/re/retdec/package.nix
@@ -6,6 +6,7 @@
 , lib
 , openssl
 , cmake
+, ninja
 , autoconf
 , automake
 , libtool
@@ -22,9 +23,10 @@
 , libffi
 , libxml2
 , zlib
+, buildEnv
 , enableTests ? true
 , buildDevTools ? true
-, compileYaraPatterns ? true
+, compileYaraPatterns ? false
 }:
 
 let
@@ -34,25 +36,36 @@ let
     owner = "capstone-engine";
     repo = "capstone";
     rev = "5.0-rc2";
-    sha256 = "sha256-nB7FcgisBa8rRDS3k31BbkYB+tdqA6Qyj9hqCnFW+ME=";
+    hash = "sha256-nB7FcgisBa8rRDS3k31BbkYB+tdqA6Qyj9hqCnFW+ME=";
   };
   llvm = fetchFromGitHub {
     owner = "avast-tl";
     repo = "llvm";
     rev = "2a1f3d8a97241c6e91710be8f84cf3cf80c03390";
-    sha256 = "sha256-+v1T0VI9R92ed9ViqsfYZMJtPCjPHCr4FenoYdLuFOU=";
+    hash = "sha256-+v1T0VI9R92ed9ViqsfYZMJtPCjPHCr4FenoYdLuFOU=";
   };
   yaracpp = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
     rev = "v4.2.0-rc1";
-    sha256 = "sha256-WcN6ClYO2d+/MdG06RHx3kN0o0WVAY876dJiG7CwJ8w=";
+    hash = "sha256-WcN6ClYO2d+/MdG06RHx3kN0o0WVAY876dJiG7CwJ8w=";
   };
   yaramod = fetchFromGitHub {
     owner = "avast";
     repo = "yaramod";
     rev = "aa06dd408c492a8f4488774caf2ee105ccc23ab5";
-    sha256 = "sha256-NVDRf2U5H92EN/Ks//uxNEaeKU+sT4VL4QyyYMO+zKk=";
+    hash = "sha256-wiD4A+6Jsd7bzGo8mmWnkb7l2XcjEgLCK/A4iW9Zt/A=";
+
+    # yaramod builds yet more dependencies. these need to be installed to "lib"
+    postFetch = ''
+      (
+      cd $out
+      shopt -s globstar
+      substituteInPlace src/CMakeLists.txt deps/**/CMakeLists.txt \
+        --replace-quiet CMAKE_ARGS 'CMAKE_ARGS -DCMAKE_INSTALL_LIBDIR=lib' \
+        --replace-quiet '$'{CMAKE_INSTALL_LIBDIR} lib
+      )
+    '';
   };
   keystone = fetchFromGitHub {
     # only for tests
@@ -71,14 +84,19 @@ let
       stripRoot = false;
     };
 
+  # checks the nix dependency "dep" matches that specified in the deps.cmake.
+  # if dep.rev is null, the check is disabled.
+  # see: https://github.com/avast/retdec/blob/master/cmake/deps.cmake
   check-dep = name: dep:
     ''
       context="$(grep ${name}_URL --after-context 1 cmake/deps.cmake)"
       expected="$(echo "$context" | grep --only-matching '".*"')"
-      have="${dep.rev}"
+      have="${builtins.toString dep.rev}"
 
       echo "checking ${name} dependency matches deps.cmake...";
-      if ! echo "$expected" | grep -q "$have"; then
+      if [[ -z "$have" ]]; then
+        echo "${name} version check disabled"
+      elif ! echo "$expected" | grep -q "$have"; then
         printf '%s\n' "${name} version does not match!"  "  nix: $have, expected: $expected"
         false
       fi
@@ -92,8 +110,7 @@ let
     SUPPORT_PKG = retdec-support;
   } // lib.optionalAttrs enableTests {
     KEYSTONE = keystone;
-    # nixpkgs googletest is used
-    # GOOGLETEST = googletest;
+    GOOGLETEST = gtest.src // { rev = null; };  # null rev disables dep version checking
   };
 
   # overwrite install-share.py to copy instead of download.
@@ -139,10 +156,13 @@ stdenv.mkDerivation (self: {
       url = "https://github.com/avast/retdec/commit/dbaab2c3d17b1eae22c581e8ab6bfefadf4ef6ae.patch";
       hash = "sha256-YqHYPGAGWT4x6C+CpsOSsOIZ+NPM2FBQtGQFs74OUIQ=";
     })
+    # aarch64 compatibility: https://github.com/avast/retdec/pull/1195 (not yet merged)
+    ./fix-long-double.patch
   ];
 
   nativeBuildInputs = [
     cmake
+    ninja
     autoconf
     automake
     libtool
@@ -167,9 +187,11 @@ stdenv.mkDerivation (self: {
     (lib.cmakeBool "RETDEC_DEV_TOOLS" buildDevTools) # build tools e.g. capstone2llvmir, retdectool
     (lib.cmakeBool "RETDEC_COMPILE_YARA" compileYaraPatterns) # build and install compiled patterns
   ] ++ lib.mapAttrsToList (k: v: lib.cmakeFeature "${k}_URL" "${v}") deps;
+  # note: *_URL variables are simply passed to ExternalProject_Add and can be file paths
+  # see: https://github.com/avast/retdec/blob/master/deps/capstone/CMakeLists.txt#L65
 
   preConfigure =
-    lib.concatStringsSep "\n" (lib.mapAttrsToList check-dep deps)
+    lib.concatLines (lib.mapAttrsToList check-dep deps)
     +
     ''
       cp -v ${install-share} ./support/install-share.py
@@ -177,60 +199,101 @@ stdenv.mkDerivation (self: {
       # the CMakeLists assume CMAKE_INSTALL_BINDIR, etc are path components but in Nix, they are absolute.
       # therefore, we need to remove the unnecessary CMAKE_INSTALL_PREFIX prepend.
       substituteInPlace ./CMakeLists.txt \
-        --replace-warn "''$"{CMAKE_INSTALL_PREFIX}/"''$"{RETDEC_INSTALL_BIN_DIR} "''$"{CMAKE_INSTALL_FULL_BINDIR} \
-        --replace-warn "''$"{CMAKE_INSTALL_PREFIX}/"''$"{RETDEC_INSTALL_LIB_DIR} "''$"{CMAKE_INSTALL_FULL_LIBDIR} \
+        --replace-fail "''$"{CMAKE_INSTALL_PREFIX}/"''$"{RETDEC_INSTALL_BIN_DIR} "''$"{CMAKE_INSTALL_FULL_BINDIR} \
+        --replace-fail "''$"{CMAKE_INSTALL_PREFIX}/"''$"{RETDEC_INSTALL_LIB_DIR} "''$"{CMAKE_INSTALL_FULL_LIBDIR} \
 
       # --replace "''$"{CMAKE_INSTALL_PREFIX}/"''$"{RETDEC_INSTALL_SUPPORT_DIR} "''$"{RETDEC_INSTALL_SUPPORT_DIR}
       # note! Nix does not set CMAKE_INSTALL_DATADIR to an absolute path, so this replacement would be incorrect
 
-      # similarly for yaramod. here, we fix the LIBDIR to lib64. for whatever reason, only "lib64" works.
+      # similarly for yaramod.
       substituteInPlace deps/yaramod/CMakeLists.txt \
-        --replace-fail "''$"{YARAMOD_INSTALL_DIR}/"''$"{CMAKE_INSTALL_LIBDIR} "''$"{YARAMOD_INSTALL_DIR}/lib64 \
-        --replace-fail CMAKE_ARGS 'CMAKE_ARGS -DCMAKE_INSTALL_LIBDIR=lib64'
+        --replace-fail "''$"{YARAMOD_INSTALL_DIR}/"''$"{CMAKE_INSTALL_LIBDIR} "''$"{YARAMOD_INSTALL_DIR}/lib
 
       # yara needs write permissions in the generated source directory.
-      echo ${lib.escapeShellArg ''
+      echo '
         ExternalProject_Add_Step(
           yara chmod WORKING_DIRECTORY ''${YARA_DIR}
           DEPENDEES download COMMAND chmod -R u+w .
         )
-      ''} >> deps/yara/CMakeLists.txt
+      ' >> deps/yara/CMakeLists.txt
+
+      # yara: to support building retdec with ninja.
+      # although retdec is built with ninja, the subproject yara is built with make.
+      substituteInPlace deps/yara/CMakeLists.txt \
+        --replace-fail '$'{YARA_MAKE_PROGRAM} $(command -v make)
+
+      # all vendored dependencies must build their libs into the "lib" subdirectory.
+      # retdec's install phase will copy these into the correct Nix output.
+      substituteInPlace deps/*/CMakeLists.txt \
+        --replace-quiet CMAKE_ARGS 'CMAKE_ARGS -DCMAKE_INSTALL_LIBDIR=lib'
 
-      # patch gtest to use the system package
-      gtest=deps/googletest/CMakeLists.txt
-      old="$(cat $gtest)"
-      (echo 'find_package(GTest REQUIRED)'; echo "$old") > $gtest
-      sed -i 's/ExternalProject_[^(]\+[(]/ set(IGNORED /g' $gtest
+      substituteInPlace src/utils/CMakeLists.txt \
+        --replace-warn '$'{RETDEC_GIT_VERSION_TAG} ${self.version} \
+        --replace-warn '$'{RETDEC_GIT_COMMIT_HASH} ${self.src.rev}
 
-      substituteInPlace $gtest \
-        --replace-fail '$'{GTEST_LIB} "GTest::gtest"\
-        --replace-fail '$'{GMOCK_LIB} "GTest::gmock"\
-        --replace-fail '$'{GTEST_MAIN_LIB} "GTest::gtest_main"\
-        --replace-fail '$'{GMOCK_MAIN_LIB} "GTest::gmock_main"
 
-      # without git history, there is no chance these tests will pass.
+      # tests: without git history, there is no chance these tests will pass.
       substituteInPlace tests/utils/version_tests.cpp \
-        --replace-quiet VersionTests DISABLED_VersionTests
+        --replace-warn VersionTests DISABLED_VersionTests
 
+
+      # scripts: patch paths
       substituteInPlace scripts/retdec-utils.py \
-        --replace-warn /usr/bin/time ${time} \
-        --replace-warn /usr/local/bin/gtime ${time}
+        --replace-fail /usr/bin/time ${time} \
+        --replace-fail /usr/local/bin/gtime ${time}
       substituteInPlace scripts/retdec-unpacker.py \
-        --replace-warn "'upx'" "'${upx}'"
+        --replace-fail "'upx'" "'${upx}'"
     '';
 
   doInstallCheck = enableTests;
   installCheckPhase = ''
-    ${python3.interpreter} "$out/bin/retdec-tests-runner.py"
+    runHook preInstallCheck
 
+    ${python3.interpreter} "''${!outputBin}/bin/retdec-tests-runner.py"
     rm -rf $out/bin/__pycache__
+
+    runHook postInstallCheck
+  '';
+
+
+  # static-code patterns are split out since they are rarely needed by end users.
+  # from retdec's wiki:
+  #   However, these are mainly for older compilers used for testing purposes.
+  #   If you want to remove code from newer compilers or some custom libraries,
+  #   you have to create your own signature files.
+  # see: https://github.com/avast/retdec/wiki/Removing-Statically-Linked-Code
+  postFixup = ''
+    mkdir -p $dev/lib/retdec
+    mv -v $out/share/retdec/cmake $dev/lib/retdec
+
+    yara_dir=share/retdec/support/generic/yara_patterns
+    mkdir -p $patterns/$yara_dir
+    mv -v $out/$yara_dir/static-code $patterns/$yara_dir
   '';
 
+  outputs = [ "out" "lib" "dev" "patterns" ];
+
+  passthru.full = buildEnv {
+    name = "${self.pname}-full-${self.version}";
+    inherit (self.finalPackage) meta;
+    paths = [ self.finalPackage.out self.finalPackage.patterns ];
+    postBuild = ''
+      config=$out/share/retdec/decompiler-config.json
+      cp -v --remove-destination $(readlink -f $config) $config
+
+      static_code=support/generic/yara_patterns/static-code/
+      substituteInPlace $config \
+        --replace-fail ./$static_code $out/share/retdec/$static_code
+    '';
+  };
+
+  passthru.deps = deps;
+
   meta = with lib; {
     description = "Retargetable machine-code decompiler based on LLVM";
     homepage = "https://retdec.com";
     license = licenses.mit;
     maintainers = with maintainers; [ katrinafyi ];
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.all;
   };
 })
