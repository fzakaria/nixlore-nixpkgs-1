From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zig: split cc and bintools wrappers
Date: Tue, 30 Jul 2024 04:39:17 +0000
Message-ID: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011/commits/2ca29c56efb89d4b0af50e4feb0a681a6a7af2f9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/bintools.nix |  34 +++++++
 pkgs/development/compilers/zig/cc.nix       | 100 ++++++--------------
 pkgs/development/compilers/zig/generic.nix  |  27 ++++++
 pkgs/development/compilers/zig/stdenv.nix   |   6 --
 4 files changed, 92 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/development/compilers/zig/bintools.nix
 delete mode 100644 pkgs/development/compilers/zig/stdenv.nix

diff --git a/pkgs/development/compilers/zig/bintools.nix b/pkgs/development/compilers/zig/bintools.nix
new file mode 100644
index 000000000000..db5803ef1865
--- /dev/null
+++ b/pkgs/development/compilers/zig/bintools.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  zig,
+  runCommand,
+  makeWrapper,
+}:
+let
+  targetPrefix = lib.optionalString (
+    stdenv.hostPlatform != stdenv.targetPlatform
+  ) "${stdenv.targetPlatform.config}-";
+in
+runCommand "zig-bintools-${zig.version}"
+  {
+    pname = "zig-bintools";
+    inherit (zig) version meta;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    passthru = {
+      isZig = true;
+      inherit targetPrefix;
+    };
+
+    inherit zig;
+  }
+  ''
+    mkdir -p $out/bin
+    for tool in ar objcopy ranlib; do
+      makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}$tool" \
+        --add-flags "$tool" \
+        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
+    done
+  ''
diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
index 763cf6033e68..71d1211d89fa 100644
--- a/pkgs/development/compilers/zig/cc.nix
+++ b/pkgs/development/compilers/zig/cc.nix
@@ -1,76 +1,38 @@
 {
   lib,
-  wrapCCWith,
-  wrapBintoolsWith,
-  makeWrapper,
-  stdenv,
   runCommand,
-  stdenv,
-  targetPackages,
   zig,
+  stdenv,
+  makeWrapper,
 }:
-wrapCCWith {
-  cc =
-    runCommand "zig-cc-${zig.version}"
-      {
-        pname = "zig-cc";
-        inherit (zig) version meta;
-
-        nativeBuildInputs = [ makeWrapper ];
-
-        passthru.isZig = true;
-        inherit zig;
-      }
-      ''
-        mkdir -p $out/bin
-        for tool in cc c++; do
-          makeWrapper "$zig/bin/zig" "$out/bin/$tool" \
-            --add-flags "$tool" \
-            --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
-        done
-
-        mv $out/bin/c++ $out/bin/clang++
-        mv $out/bin/cc $out/bin/clang
-      '';
-
-  bintools =
-    let
-      targetPrefix = lib.optionalString (
-        stdenv.hostPlatform != stdenv.targetPlatform
-      ) "${stdenv.targetPlatform.config}-";
-    in
-    wrapBintoolsWith {
-      bintools =
-        runCommand "zig-bintools-${zig.version}"
-          {
-            pname = "zig-bintools";
-            inherit (zig) version meta;
-
-            nativeBuildInputs = [ makeWrapper ];
-
-            passthru = {
-              isZig = true;
-              inherit targetPrefix;
-            };
-
-            inherit zig;
-          }
-          ''
-            mkdir -p $out/bin
-            for tool in ar objcopy; do
-              makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}-$tool" \
-                --add-flags "$tool" \
-                --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
-            done
-          '';
+let
+  targetPrefix = lib.optionalString (
+    stdenv.hostPlatform != stdenv.targetPlatform
+  ) "${stdenv.targetPlatform.config}-";
+in
+runCommand "zig-cc-${zig.version}"
+  {
+    pname = "zig-cc";
+    inherit (zig) version meta;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    passthru = {
+      isZig = true;
+      inherit targetPrefix;
     };
 
-  nixSupport.cc-cflags =
-    [
-      "-target"
-      "${stdenv.targetPlatform.parsed.cpu.name}-${stdenv.targetPlatform.parsed.kernel.name}-${stdenv.targetPlatform.parsed.abi.name}"
-    ]
-    ++ lib.optional (
-      stdenv.targetPlatform.isLinux && !(targetPackages.isStatic or false)
-    ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
-}
+    inherit zig;
+  }
+  ''
+    mkdir -p $out/bin
+    for tool in cc c++ ld.lld; do
+      makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}$tool" \
+        --add-flags "$tool" \
+        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
+    done
+
+    mv $out/bin/${targetPrefix}c++ $out/bin/${targetPrefix}clang++
+    mv $out/bin/${targetPrefix}cc $out/bin/${targetPrefix}clang
+    mv $out/bin/${targetPrefix}ld.lld $out/bin/${targetPrefix}ld
+  ''
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index a952880fff3f..0fd210f5da14 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   llvmPackages,
+  targetPackages,
   libxml2,
   zlib,
   coreutils,
@@ -11,6 +12,9 @@
   version,
   hash,
   patches ? [ ],
+  overrideCC,
+  wrapCCWith,
+  wrapBintoolsWith,
 }@args:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -136,6 +140,29 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru = {
+    hook = callPackage ./hook.nix { zig = finalAttrs.finalPackage; };
+
+    bintools-unwrapped = callPackage ./bintools.nix { zig = finalAttrs.finalPackage; };
+    bintools = wrapBintoolsWith { bintools = finalAttrs.finalPackage.bintools-unwrapped; };
+
+    cc-unwrapped = callPackage ./cc.nix { zig = finalAttrs.finalPackage; };
+    cc = wrapCCWith {
+      cc = finalAttrs.finalPackage.cc-unwrapped;
+      bintools = finalAttrs.finalPackage.bintools;
+      nixSupport.cc-cflags =
+        [
+          "-target"
+          "${stdenv.targetPlatform.parsed.cpu.name}-${stdenv.targetPlatform.parsed.kernel.name}-${stdenv.targetPlatform.parsed.abi.name}"
+        ]
+        ++ lib.optional (
+          stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.isStatic or false)
+        ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
+    };
+
+    stdenv = overrideCC stdenv finalAttrs.finalPackage.cc;
+  };
+
   meta = {
     description = "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
     homepage = "https://ziglang.org/";
diff --git a/pkgs/development/compilers/zig/stdenv.nix b/pkgs/development/compilers/zig/stdenv.nix
deleted file mode 100644
index e8b29a7c8aba..000000000000
--- a/pkgs/development/compilers/zig/stdenv.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  stdenv,
-  overrideCC,
-  zig,
-}:
-overrideCC stdenv zig.cc
