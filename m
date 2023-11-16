From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Fix typos
Date: Thu, 16 Nov 2023 07:00:57 +0000
Message-ID: <267814.patch.30cae7526d08@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/30cae7526d082c0d04868e2a1cff77277a643aa9
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/16/default.nix | 214 +++++++++---------
 1 file changed, 107 insertions(+), 107 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 3b174c019614..6ba5c7835f81 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -1,7 +1,7 @@
 { lowPrio, newScope, pkgs, lib, stdenv, cmake, ninja
 , preLibcCrossHeaders
 , libxml2, python3, fetchFromGitHub, overrideCC, wrapCCWith, wrapBintoolsWith
-, libxcrpt
+, libxcrypt
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 , targetLlvm
@@ -77,7 +77,7 @@ echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
 '';
 mkExtraBuildCommandsNoLibc = cc: mkExtraBuildCommands0 cc + ''
 ln -s "${targetLlvmLibraries.compiler-rt-no-libc.out}/lib" "$rsrc/lib"
-ln -s "${targetLlvmLibraries.compiler-rr-no-libc.out}/share" "$rsrc/share"
+ln -s "${targetLlvmLibraries.compiler-rt-no-libc.out}/share" "$rsrc/share"
 '';
 mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
 ln -s "${targetLlvmLibraries.compiler-rt-libc.out}/lib" "$rsrc/lib"
@@ -165,18 +165,18 @@ cp -r ${monorepoSrc}/lldb "$out"
 '') { };
 patches =
 let
-  resourceDirPatch = callPackage
-    ({ substituteAll, libclang }: substituteAll
-      {
-	src = ./lldb/resource-dir.patch;
-	clangLibDir = "${libclang.lib}/lib";
-      })
-    { };
+resourceDirPatch = callPackage
+({ substituteAll, libclang }: substituteAll
+{
+src = ./lldb/resource-dir.patch;
+clangLibDir = "${libclang.lib}/lib";
+})
+{ };
 in
 [
-  # FIXME: do we need this? ./procfs.patch
-  resourceDirPatch
-  ../common/lldb/gnu-install-dirs.patch
+# FIXME: do we need this? ./procfs.patch
+resourceDirPatch
+../common/lldb/gnu-install-dirs.patch
 ]
 # This is a stopgap solution if/until the macOS SDK used for x86_64 is
 # updated.
@@ -188,9 +188,9 @@ in
 # See here for some context:
 # https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132
 ++ lib.optional (
-  stdenv.targetPlatform.isDarwin
-    && !stdenv.targetPlatform.isAarch64
-    && (lib.versionOlder darwin.apple_sdk.sdk.version "11.0")
+stdenv.targetPlatform.isDarwin
+&& !stdenv.targetPlatform.isAarch64
+&& (lib.versionOlder darwin.apple_sdk.sdk.version "11.0")
 ) ./lldb/cpu_subtype_arm64e_replacement.patch;
 inherit llvm_meta;
 };
@@ -218,105 +218,105 @@ cc = tools.clang-unwrapped;
 libcxx = targetLlvmLibraries.libcxx;
 bintools = bintools';
 extraPackages = [
-        libcxx.cxxabi
-        targetLlvmLibraries.compiler-rt-libc
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
-        targetLlvmLibraries.libunwind
-      ];
-      extraBuildCommands = mkExtraBuildCommands cc;
-      nixSupport.cc-cflags =
-        [
-          "-rtlib=compiler-rt"
-          "-Wno-unused-command-line-argument"
-          "-B${targetLlvmLibraries.compiler-rt-libc}/lib"
-        ]
-        ++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
-        ++ lib.optional
-        (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
-        "-lunwind"
-        ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
-      nixSupport.cc-ldflags = lib.optionals (!stdenv.targetPlatform.isWasm) [ "-L${targetLlvmLibraries.libunwind}/lib" ];
-    };
+libcxx.cxxabi
+targetLlvmLibraries.compiler-rt-libc
+] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
+targetLlvmLibraries.libunwind
+];
+extraBuildCommands = mkExtraBuildCommands cc;
+nixSupport.cc-cflags =
+[
+  "-rtlib=compiler-rt"
+  "-Wno-unused-command-line-argument"
+  "-B${targetLlvmLibraries.compiler-rt-libc}/lib"
+]
+++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
+++ lib.optional
+(!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
+"-lunwind"
+++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
+nixSupport.cc-ldflags = lib.optionals (!stdenv.targetPlatform.isWasm) [ "-L${targetLlvmLibraries.libunwind}/lib" ];
+};
 
-      clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
-        cc = tools.clang-unwrapped;
-        libcxx = targetLlvmLibraries.libcxx;
-        bintools = bintools';
-        extraPackages = [
-          libcxx.cxxabi
-          targetLlvmLibraries.compiler-rt-no-libc
-        ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
-          targetLlvmLibraries.libunwind
-        ];
-        extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
-        nixSupport.cc-cflags = [
-          "-rtlib=compiler-rt"
-          "-Wno-unused-command-line-argument"
-          "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
-        ]
-        ++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
-        ++ lib.optional
-        (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
-        "-lunwind"
-        ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
-      };
+clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
+cc = tools.clang-unwrapped;
+libcxx = targetLlvmLibraries.libcxx;
+bintools = bintools';
+extraPackages = [
+  libcxx.cxxabi
+  targetLlvmLibraries.compiler-rt-no-libc
+] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
+  targetLlvmLibraries.libunwind
+];
+extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
+nixSupport.cc-cflags = [
+  "-rtlib=compiler-rt"
+  "-Wno-unused-command-line-argument"
+  "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
+]
+++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
+++ lib.optional
+(!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
+"-lunwind"
+++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
+};
 
-      clangWithLibcAndBasicRt = wrapCCWith rec {
-        cc = tools.clang-unwrapped;
-        libcxx = null;
-        bintools = bintools';
-        extraPackages = [
-          targetLlvmLibraries.compiler-rt-no-libc
-        ];
-        extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
-        nixSupport.cc-cflags = [
-          "-rtlib=compiler-rt"
-          "-Wno-unused-command-line-argument"
-          "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
-          "-nostdlib++"
-        ];
-      };
+clangWithLibcAndBasicRt = wrapCCWith rec {
+cc = tools.clang-unwrapped;
+libcxx = null;
+bintools = bintools';
+extraPackages = [
+  targetLlvmLibraries.compiler-rt-no-libc
+];
+extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
+nixSupport.cc-cflags = [
+  "-rtlib=compiler-rt"
+  "-Wno-unused-command-line-argument"
+  "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
+  "-nostdlib++"
+];
+};
 
-      clangNoLibcWithBasicRt = wrapCCWith rec {
-        cc = tools.clang-unwrapped;
-        libcxx = null;
-        bintools = bintoolsNoLibc';
-        extraPackages = [ targetLlvmLibraries.compiler-rt-no-libc ];
-        extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
-        nixSupport.cc-cflags = [
-          "-rtlib=compiler-rt"
-          "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
-          "-nostdlib++"
-        ];
-      };
+clangNoLibcWithBasicRt = wrapCCWith rec {
+cc = tools.clang-unwrapped;
+libcxx = null;
+bintools = bintoolsNoLibc';
+extraPackages = [ targetLlvmLibraries.compiler-rt-no-libc ];
+extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
+nixSupport.cc-cflags = [
+  "-rtlib=compiler-rt"
+  "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
+  "-nostdlib++"
+];
+};
 
-      clangNoLibcNoRt = wrapCCWith rec {
-        cc = tools.clang-unwrapped;
-        libcxx = null;
-        bintools = bintoolsNoLibc';
-        extraPackages = [ ];
-        extraBuildCommands = mkExtraBuildCommands0 cc;
-        nixSupport.cc-cflags = [
-          "-nostartfiles"
-        ];
-      };
+clangNoLibcNoRt = wrapCCWith rec {
+cc = tools.clang-unwrapped;
+libcxx = null;
+bintools = bintoolsNoLibc';
+extraPackages = [ ];
+extraBuildCommands = mkExtraBuildCommands0 cc;
+nixSupport.cc-cflags = [
+  "-nostartfiles"
+];
+};
 
-    # Has to be in tools despite mostly being a library,
-    # because we use a native helper executable from a
-    # non-cross build in cross builds.
-    libclc = callPackage ../common/libclc.nix {
-      inherit buildLlvmTools;
-    };
-  });
+# Has to be in tools despite mostly being a library,
+# because we use a native helper executable from a
+# non-cross build in cross builds.
+libclc = callPackage ../common/libclc.nix {
+inherit buildLlvmTools;
+};
+});
 
-  libraries = lib.makeExtensible (libraries: let
-    callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake ninja libxml2 python3 release_version version monorepoSrc; });
-  in {
+libraries = lib.makeExtensible (libraries: let
+callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake ninja libxml2 python3 release_version version monorepoSrc; });
+in {
 
-    compiler-rt-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
-      libxcrypt = libxcrpt.override {
-        stdenv =  overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx;
+compiler-rt-libc = callPackage ./compiler-rt {
+inherit llvm_meta;
+libxcrypt = libxcrypt.override {
+stdenv =  overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx;
       };
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
                then overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
