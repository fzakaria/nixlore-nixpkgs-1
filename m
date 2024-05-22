From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] {lib.systems.parse,stdenv.cc}: add cpu model
Date: Wed, 22 May 2024 01:45:07 +0000
Message-ID: <313539.patch.681514cd7119@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/681514cd711970a74b12ff96877e38544c1b368f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements the "cpuModel" attribute into system and pass it into the CC
wrapper. This is meant as a multi-tool alternative to "gcc.cpu".
---
 lib/systems/default.nix                   |  12 ++-
 lib/systems/examples.nix                  |  10 ++
 lib/systems/inspect.nix                   |   1 +
 lib/systems/parse.nix                     | 124 ++++++++++++++++++++++
 pkgs/build-support/cc-wrapper/default.nix |  41 +++++--
 pkgs/test/default.nix                     |   1 +
 pkgs/top-level/all-packages.nix           |  19 +++-
 7 files changed, 193 insertions(+), 15 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index a6ceef2cc3a1..72d91eab22b0 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -83,6 +83,16 @@ let
       # Derived meta-data
       useLLVM = final.isFreeBSD || final.isOpenBSD;
 
+      cpuModel = let
+        name = args.cpuModel or "generic";
+      in if isString name then
+        (parse.cpuModels final).${name} or (throw "Unknown CPU model ${name} for CPU architecture ${final.parsed.cpu.name}")
+      else if isFunction name then
+        name final
+      else name;
+
+      isCpuModelGeneric = final.cpuModel == (parse.cpuModels final).generic;
+
       libc =
         /**/ if final.isDarwin                then "libSystem"
         else if final.isMinGW                 then "msvcrt"
@@ -307,7 +317,7 @@ let
 
     }) // mapAttrs (n: v: v final.parsed) inspect.predicates
       // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
-      // args // {
+      // builtins.removeAttrs args [ "cpuModel" ] // {
         rust = rust // {
           # Once args.rustc.platform.target-family is deprecated and
           # removed, there will no longer be any need to modify any
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 20f96f0849d1..bbc720200296 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -53,6 +53,16 @@ rec {
     config = "armv7l-unknown-linux-gnueabihf";
   };
 
+  asahi-m1 = {
+    config = "aarch64-unknown-linux-gnu";
+    cpuModel = "apple_m1";
+  };
+
+  asahi-m2 = {
+    config = "aarch64-unknown-linux-gnu";
+    cpuModel = "apple_m2";
+  };
+
   aarch64-multiplatform = {
     config = "aarch64-unknown-linux-gnu";
   };
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..bbf0cecc0ddd 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -21,6 +21,7 @@ let
     kernelFamilies
     significantBytes
     cpuTypes
+    cpuModels
     execFormats
     ;
 
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2ee288f2c1f..cddda1a16e7e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -421,6 +421,130 @@ rec {
 
   ################################################################################
 
+  types.openCpuModel = mkOptionType {
+    name = "cpu-model";
+    description = "cpu model";
+    merge = mergeOneOption;
+  };
+
+  types.cpuModel = platform: enum (attrValues (cpuModels platform));
+
+  cpuModels = platform: let
+    mkCpuModel = { zig ? "baseline", gnu ? "generic", llvm ? "generic", inferiors ? [], features ? [] }@args:
+      { zig = "baseline"; gnu = "generic"; llvm = "generic"; inferiors = []; features = []; } // args;
+    mkSimpleCpuModel = name:
+      mkCpuModel {
+        llvm = name;
+        gnu = name;
+        zig = builtins.replaceStrings [ "-" ] [ "_" ] name;
+        inferiors = [];
+        features = [];
+      };
+    generic = mkCpuModel {};
+
+    sets = {
+      aarch64 = {
+        ampere1 = mkSimpleCpuModel "ampere1";
+        ampere1a = mkSimpleCpuModel "ampere1a";
+        apple_m1 = (mkSimpleCpuModel "apple-m1") // { gnu = "generic"; };
+        apple_m2 = (mkSimpleCpuModel "apple-m2") // { gnu = "generic"; };
+        cortex_a53 = mkSimpleCpuModel "cortex-a53";
+        neoverse_n1 = mkSimpleCpuModel {
+          gnu = "armv8-a";
+          llvm = "neoverse-n1";
+          zig = "neoverse_n1";
+        };
+        neoverse_n2 = mkCpuModel {
+          gnu = "armv8-a";
+          llvm = "neoverse-n2";
+          zig = "neoverse_n2";
+        };
+        neoverse_n3 = mkCpuModel {
+          gnu = "armv9-a";
+          llvm =
+            /**/ if (platform ? llvmVersion && lib.versionAtLeast platform.llvmVersion "19") then "neoverse-n3"
+            else "armv9-a";
+          zig = "cortex-a510";
+        };
+      };
+      x86_64 = {
+        x86-64 = mkSimpleCpuModel "x86-64";
+
+        x86-64-v2 = (mkSimpleCpuModel "x86-64-v2") // {
+          inferiors = [ "x86-64" ];
+          features = [ "sse3" "ssse3" "sse4_1" "sse4_2" ];
+        };
+
+        x86-64-v3 = (mkSimpleCpuModel "x86-64-v3") // {
+          inferiors = [ "x86-64-v2" ] ++ sets.x86_64.x86-64-v2.inferiors;
+          features = [ "avx" "avx2" "fma" ] ++ sets.x86_64.x86-64-v2.features;
+        };
+
+        x86-64-v4 = (mkSimpleCpuModel "x86-64-v4") // {
+          inferiors = [ "x86-64-v3" ] ++ sets.x86_64.x86-64-v3.inferiors;
+          features = [ "avx" "avx2" "avx512" "fma" ] ++ sets.x86_64.x86-64-v2.features;
+        };
+
+        nehalem = (mkSimpleCpuModel "nehalem") // {
+          inferiors = [ "x86-64-v2" ] ++ sets.x86_64.x86-64-v2.inferiors;
+          features = [ "aes" ] ++ sets.x86_64.x86-64-v2.features;
+        };
+
+        westmere = (mkSimpleCpuModel "westmere") // {
+          inferiors = [ "nehalem" ] ++ sets.x86_64.nehalem.inferiors;
+          inherit (sets.x86_64.nehalem) features;
+        };
+
+        sandybridge = (mkSimpleCpuModel "sandybridge") // {
+          inferiors = [ "westmere" ] ++ sets.x86_64.westmere.inferiors;
+          features = [ "avx" ] ++ sets.x86_64.westmere.features;
+        };
+
+        ivybridge = (mkSimpleCpuModel "ivybridge") // {
+          inferiors = [ "sandybridge" ] ++ sets.x86_64.sandybridge.inferiors;
+          inherit (sets.x86_64.sandybridge) features;
+        };
+
+        haswell = (mkSimpleCpuModel "haswell") // {
+          inferiors = lib.unique ([ "ivybridge" "x86-64-v3" ] ++ sets.x86_64.ivybridge.inferiors ++ sets.x86_64.x86-64-v3.inferiors);
+          features = [ "avx2" "fma" ] ++ sets.x86_64.ivybridge.features;
+        };
+
+        broadwell = (mkSimpleCpuModel "broadwell") // {
+          inferiors = [ "haswell" ] ++ sets.x86_64.haswell.inferiors;
+          inherit (sets.x86_64.ivybridge) features;
+        };
+
+        skylake = (mkSimpleCpuModel "skylake") // {
+          inferiors = [ "broadwell" ] ++ sets.x86_64.broadwell.inferiors;
+          inherit (sets.x86_64.broadwell) features;
+        };
+
+        skylake-avx512 = (mkSimpleCpuModel "skylake-avx512") // {
+          inferiors = lib.unique ([ "skylake" "x86-64-v4" ] ++ sets.x86_64.skylake.inferiors ++ sets.x86_64.x86-64-v4.inferiors);
+          features = [ "avx512" ] ++ sets.x86_64.broadwell.features;
+        };
+
+        znver1 = (mkSimpleCpuModel "znver1") // {
+          inferiors = [ "skylake" ] ++ sets.x86_64.skylake.inferiors;
+          features = [ "sse4a" ] ++ sets.x86_64.skylake.features;
+        };
+
+        znver2 = (mkSimpleCpuModel "znver2") // {
+          inferiors = [ "znver1" ] ++ sets.x86_64.znver1.inferiors;
+          inherit (sets.x86_64.znver1) features;
+        };
+
+        znver3 = (mkSimpleCpuModel "znver3") // {
+          inferiors = [ "znver2" ] ++ sets.x86_64.znver2.inferiors;
+          inherit (sets.x86_64.znver2) features;
+        };
+      };
+    };
+  in setTypes types.openCpuModel ((sets.${platform.parsed.cpu.name} or {}) // { inherit generic; });
+
+  ################################################################################
+
   types.parsedPlatform = mkOptionType {
     name = "system";
     description = "fully parsed representation of llvm- or nix-style platform tuple";
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 001123fe3d85..bb36ad4cb44d 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -197,6 +197,18 @@ let
     else
       false;
 
+  isGccCpuSupported = arch:
+    if isGNU then
+      {
+        generic = !targetPlatform.isx86;
+      }.${arch} or true
+    else if isClang then
+      {
+        # TODO: test clang
+      }.${arch} or true
+    else
+      false;
+
   isGccTuneSupported = tune:
     # for x86 -mtune= takes the same values as -march, plus two more:
     if targetPlatform.isx86 then
@@ -226,6 +238,12 @@ let
     else
       false;
 
+  # Pick a CPU model based on the compiler we're using.
+  cpuModel = if (targetPlatform ? cpuModel) then
+    /**/ if isGNU then targetPlatform.cpuModel.gnu
+    else targetPlatform.cpuModel.llvm
+  else null;
+
   # Clang does not support as many `-mtune=` values as gcc does;
   # this function will return the best possible approximation of the
   # provided `-mtune=` value, or `null` if none exists.
@@ -243,9 +261,11 @@ let
        then guess
        else null;
 
-  thumb = if targetPlatform.gcc.thumb then "thumb" else "arm";
-  tune = if targetPlatform ? gcc.tune
-         then findBestTuneApproximation targetPlatform.gcc.tune
+  thumb = if targetPlatform.thumb then "thumb" else "arm";
+  tune = if targetPlatform ? tune
+         /**/ then findBestTuneApproximation targetPlatform.tune
+         else if cpuModel != null
+         /**/ then findBestTuneApproximation cpuModel
          else null;
 
   # Machine flags. These are necessary to support
@@ -253,20 +273,21 @@ let
   # TODO: We should make a way to support miscellaneous machine
   # flags and other gcc flags as well.
 
-  machineFlags =
+  machineFlags = let
+  in
     # Always add -march based on cpu in triple. Sometimes there is a
     # discrepency (x86_64 vs. x86-64), so we provide an "arch" arg in
     # that case.
-    optional (targetPlatform ? gcc.arch && !(targetPlatform.isDarwin && targetPlatform.isAarch64) && isGccArchSupported targetPlatform.gcc.arch) "-march=${targetPlatform.gcc.arch}" ++
+    optional (cpuModel != null && !isClang && !(targetPlatform.isDarwin && targetPlatform.isAarch64) && isGccArchSupported cpuModel) "-march=${cpuModel}" ++
     # TODO: aarch64-darwin has mcpu incompatible with gcc
-    optional (targetPlatform ? gcc.cpu && !(targetPlatform.isDarwin && targetPlatform.isAarch64)) "-mcpu=${targetPlatform.gcc.cpu}" ++
+    optional (cpuModel != null && (isClang || !(targetPlatform.isDarwin && targetPlatform.isAarch64)) && isGccCpuSupported cpuModel) "-mcpu=${cpuModel}" ++
     # -mfloat-abi only matters on arm32 but we set it here
     # unconditionally just in case. If the abi specifically sets hard
     # vs. soft floats we use it here.
-    optional (targetPlatform ? gcc.float-abi) "-mfloat-abi=${targetPlatform.gcc.float-abi}" ++
-    optional (targetPlatform ? gcc.fpu) "-mfpu=${targetPlatform.gcc.fpu}" ++
-    optional (targetPlatform ? gcc.mode) "-mmode=${targetPlatform.gcc.mode}" ++
-    optional (targetPlatform ? gcc.thumb) "-m${thumb}" ++
+    optional (targetPlatform ? float-abi) "-mfloat-abi=${targetPlatform.float-abi}" ++
+    optional (targetPlatform ? fpu) "-mfpu=${targetPlatform.fpu}" ++
+    optional (targetPlatform ? mode) "-mmode=${targetPlatform.mode}" ++
+    optional (targetPlatform ? thumb) "-m${thumb}" ++
     optional (tune != null) "-mtune=${tune}";
 
   defaultHardeningFlags = bintools.defaultHardeningFlags or [];
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index a695ed09acfc..2615954990ae 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -9,6 +9,7 @@ with pkgs;
       pkgSets = lib.pipe pkgNames [
         (filter (lib.hasPrefix "llvmPackages"))
         (filter (n: n != "rocmPackages.llvm"))
+        (filter (n: n != "llvmPackagesSet"))
         # Are throw aliases.
         (filter (n: n != "llvmPackages_rocm"))
         (filter (n: n != "llvmPackages_latest"))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 600e2ae06b85..d3afe20a1469 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6225,7 +6225,9 @@ with pkgs;
   gerbilPackages-unstable = pkgs.gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
   glow-lang = pkgs.gerbilPackages-unstable.glow-lang;
 
-  default-gcc-version = 13;
+  default-gcc-version =
+    if stdenv.targetPlatform ? gccVersion then stdenv.targetPlatform.gccVersion
+    else 13;
   gcc = pkgs.${"gcc${toString default-gcc-version}"};
   gccFun = callPackage ../development/compilers/gcc;
   gcc-unwrapped = gcc.cc;
@@ -6830,10 +6832,18 @@ with pkgs;
     # taking the min bound of that.
     minSupported = toString (lib.trivial.max (choose stdenv.hostPlatform) (choose
       stdenv.targetPlatform));
-  in pkgs.${"llvmPackages_${minSupported}"};
+    version = if stdenv.targetPlatform ? llvmVersion then
+      # Try to match the LLVM version the target platform is expecting.
+      lib.elemAt (lib.attrNames (lib.filterAttrs (version: set:
+        (version == stdenv.targetPlatform.llvmVersion)
+        || (lib.strings.compareVersions set.release_version stdenv.targetPlatform.llvmVersion == 0)
+        || (lib.versions.major set.release_version == stdenv.targetPlatform.llvmVersion)
+      ) (lib.removeAttrs llvmPackagesSet [ "recurseForDerivations" ]))) 0
+    else minSupported;
+  in pkgs.${"llvmPackages_${version}"};
 
   inherit (rec {
-    llvmPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/llvm { });
+    llvmPackagesSet = lib.removeAttrs (recurseIntoAttrs (callPackages ../development/compilers/llvm { })) [ "git" ];
 
     llvmPackages_12 = llvmPackagesSet."12";
     llvmPackages_13 = llvmPackagesSet."13";
@@ -6854,7 +6864,8 @@ with pkgs;
     lldb_19 = llvmPackages_19.lldb;
     llvm_19 = llvmPackages_19.llvm;
     bolt_19 = llvmPackages_19.bolt;
-  }) llvmPackages_12
+  }) llvmPackagesSet
+    llvmPackages_12
     llvmPackages_13
     llvmPackages_14
     llvmPackages_15
