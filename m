From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.systems: remove architecture
Date: Wed, 22 May 2024 01:45:08 +0000
Message-ID: <313539.patch.d0d1e74f7c92@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/d0d1e74f7c92bbb9e6f11cbf22faeb27efa8b3f7
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix             | 140 ----------------------
 lib/systems/default.nix                   |  21 +++-
 lib/systems/examples.nix                  |  10 +-
 lib/systems/parse.nix                     |   4 +-
 lib/systems/platforms.nix                 | 113 ++++++++++-------
 pkgs/build-support/cc-wrapper/default.nix |   1 +
 pkgs/stdenv/generic/make-derivation.nix   |   4 +-
 7 files changed, 97 insertions(+), 196 deletions(-)
 delete mode 100644 lib/systems/architectures.nix

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
deleted file mode 100644
index df8ff438b17b..000000000000
--- a/lib/systems/architectures.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{ lib }:
-
-rec {
-  # gcc.arch to its features (as in /proc/cpuinfo)
-  features = {
-    # x86_64 Generic
-    # Spec: https://gitlab.com/x86-psABIs/x86-64-ABI/
-    default        = [ ];
-    x86-64         = [ ];
-    x86-64-v2      = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];
-    x86-64-v3      = [ "sse3" "ssse3" "sse4_1" "sse4_2"               "avx" "avx2"          "fma"        ];
-    x86-64-v4      = [ "sse3" "ssse3" "sse4_1" "sse4_2"               "avx" "avx2" "avx512" "fma"        ];
-    # x86_64 Intel
-    nehalem        = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
-    westmere       = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
-    sandybridge    = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
-    ivybridge      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
-    haswell        = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
-    broadwell      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
-    skylake        = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
-    skylake-avx512 = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    cannonlake     = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    icelake-client = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    icelake-server = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    cascadelake    = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    cooperlake     = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    tigerlake      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    alderlake      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
-    sapphirerapids = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    emeraldrapids  = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
-    # x86_64 AMD
-    btver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];
-    btver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
-    bdver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx"                 "fma" "fma4" ];
-    bdver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx"                 "fma" "fma4" ];
-    bdver3         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx"                 "fma" "fma4" ];
-    bdver4         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma" "fma4" ];
-    znver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
-    znver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
-    znver3         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
-    znver4         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2" "avx512" "fma"        ];
-    # other
-    armv5te        = [ ];
-    armv6          = [ ];
-    armv7-a        = [ ];
-    armv8-a        = [ ];
-    mips32         = [ ];
-    loongson2f     = [ ];
-  };
-
-  # a superior CPU has all the features of an inferior and is able to build and test code for it
-  inferiors = {
-    # x86_64 Generic
-    default   = [ ];
-    x86-64    = [ ];
-    x86-64-v2 = [ "x86-64"    ];
-    x86-64-v3 = [ "x86-64-v2" ] ++ inferiors.x86-64-v2;
-    x86-64-v4 = [ "x86-64-v3" ] ++ inferiors.x86-64-v3;
-
-    # x86_64 Intel
-    # https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
-    nehalem        = [ "x86-64-v2"   ] ++ inferiors.x86-64-v2;
-    westmere       = [ "nehalem"     ] ++ inferiors.nehalem;
-    sandybridge    = [ "westmere"    ] ++ inferiors.westmere;
-    ivybridge      = [ "sandybridge" ] ++ inferiors.sandybridge;
-
-    haswell        = lib.unique ([ "ivybridge" "x86-64-v3" ] ++ inferiors.ivybridge ++ inferiors.x86-64-v3);
-    broadwell      = [ "haswell"   ] ++ inferiors.haswell;
-    skylake        = [ "broadwell" ] ++ inferiors.broadwell;
-
-    skylake-avx512 = lib.unique ([ "skylake" "x86-64-v4" ] ++ inferiors.skylake ++ inferiors.x86-64-v4);
-    cannonlake     = [ "skylake-avx512" ] ++ inferiors.skylake-avx512;
-    icelake-client = [ "cannonlake"     ] ++ inferiors.cannonlake;
-    icelake-server = [ "icelake-client" ] ++ inferiors.icelake-client;
-    cascadelake    = [ "cannonlake"     ] ++ inferiors.cannonlake;
-    cooperlake     = [ "cascadelake"    ] ++ inferiors.cascadelake;
-    tigerlake      = [ "icelake-server" ] ++ inferiors.icelake-server;
-    sapphirerapids = [ "tigerlake"      ] ++ inferiors.tigerlake;
-    emeraldrapids  = [ "sapphirerapids" ] ++ inferiors.sapphirerapids;
-
-    # CX16 does not exist on alderlake, while it does on nearly all other intel CPUs
-    alderlake      = [ ];
-
-    # x86_64 AMD
-    # TODO: fill this (need testing)
-    btver1         = [ ];
-    btver2         = [ ];
-    bdver1         = [ ];
-    bdver2         = [ ];
-    bdver3         = [ ];
-    bdver4         = [ ];
-    # Regarding `skylake` as inferior of `znver1`, there are reports of
-    # successful usage by Gentoo users and Phoronix benchmarking of different
-    # `-march` targets.
-    #
-    # The GCC documentation on extensions used and wikichip documentation
-    # regarding supperted extensions on znver1 and skylake was used to create
-    # this partial order.
-    #
-    # Note:
-    #
-    # - The successors of `skylake` (`cannonlake`, `icelake`, etc) use `avx512`
-    #   which no current AMD Zen michroarch support.
-    # - `znver1` uses `ABM`, `CLZERO`, `CX16`, `MWAITX`, and `SSE4A` which no
-    #   current Intel microarch support.
-    #
-    # https://www.phoronix.com/scan.php?page=article&item=amd-znver3-gcc11&num=1
-    # https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
-    # https://en.wikichip.org/wiki/amd/microarchitectures/zen
-    # https://en.wikichip.org/wiki/intel/microarchitectures/skylake
-    znver1         = [ "skylake" ] ++ inferiors.skylake; # Includes haswell and x86-64-v3
-    znver2         = [ "znver1"  ] ++ inferiors.znver1;
-    znver3         = [ "znver2"  ] ++ inferiors.znver2;
-    znver4         = lib.unique ([ "znver3" "x86-64-v4" ] ++ inferiors.znver3 ++ inferiors.x86-64-v4);
-
-    # other
-    armv5te        = [ ];
-    armv6          = [ ];
-    armv7-a        = [ ];
-    armv8-a        = [ ];
-    mips32         = [ ];
-    loongson2f     = [ ];
-  };
-
-  predicates = let
-    featureSupport = feature: x: builtins.elem feature features.${x} or [];
-  in {
-    sse3Support    = featureSupport "sse3";
-    ssse3Support   = featureSupport "ssse3";
-    sse4_1Support  = featureSupport "sse4_1";
-    sse4_2Support  = featureSupport "sse4_2";
-    sse4_aSupport  = featureSupport "sse4a";
-    avxSupport     = featureSupport "avx";
-    avx2Support    = featureSupport "avx2";
-    avx512Support  = featureSupport "avx512";
-    aesSupport     = featureSupport "aes";
-    fmaSupport     = featureSupport "fma";
-    fma4Support    = featureSupport "fma4";
-  };
-}
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 72d91eab22b0..02b583784019 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -25,7 +25,24 @@ let
   inspect = import ./inspect.nix { inherit lib; };
   platforms = import ./platforms.nix { inherit lib; };
   examples = import ./examples.nix { inherit lib; };
-  architectures = import ./architectures.nix { inherit lib; };
+
+  architectures = throw "architectures was replaced by `cpuModel` attribute";
+
+  predicates = features: let
+    featureSupport = feature: builtins.elem feature (if (features == null) then [] else features);
+  in {
+    sse3Support    = featureSupport "sse3";
+    ssse3Support   = featureSupport "ssse3";
+    sse4_1Support  = featureSupport "sse4_1";
+    sse4_2Support  = featureSupport "sse4_2";
+    sse4_aSupport  = featureSupport "sse4a";
+    avxSupport     = featureSupport "avx";
+    avx2Support    = featureSupport "avx2";
+    avx512Support  = featureSupport "avx512";
+    aesSupport     = featureSupport "aes";
+    fmaSupport     = featureSupport "fma";
+    fma4Support    = featureSupport "fma4";
+  };
 
   /**
     Elaborated systems contain functions, which means that they don't satisfy
@@ -316,7 +333,7 @@ let
           else throw "Don't know how to run ${final.config} executables.";
 
     }) // mapAttrs (n: v: v final.parsed) inspect.predicates
-      // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
+      // predicates (final.cpuModel.features or [])
       // builtins.removeAttrs args [ "cpuModel" ] // {
         rust = rust // {
           # Once args.rustc.platform.target-family is deprecated and
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index bbc720200296..6599a4861d5a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -26,7 +26,7 @@ rec {
   };
   ppc64-musl = {
     config = "powerpc64-unknown-linux-musl";
-    gcc = { abi = "elfv2"; };
+    abi = "elfv2";
   };
 
   sheevaplug = {
@@ -208,10 +208,12 @@ rec {
     libc = "newlib";
     # GCC8+ does not build without this
     # (https://www.mail-archive.com/gcc-bugs@gcc.gnu.org/msg552339.html):
-    gcc = {
-      arch = "armv5t";
-      fpu = "vfp";
+    cpuModel = {
+      gnu = "armv5t";
+      llvm = "armv5t";
+      zig = "armv5t";
     };
+    fpu = "vfp";
   };
 
   aarch64-embedded = {
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index cddda1a16e7e..cdd5efe89a8e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -446,8 +446,8 @@ rec {
       aarch64 = {
         ampere1 = mkSimpleCpuModel "ampere1";
         ampere1a = mkSimpleCpuModel "ampere1a";
-        apple_m1 = (mkSimpleCpuModel "apple-m1") // { gnu = "generic"; };
-        apple_m2 = (mkSimpleCpuModel "apple-m2") // { gnu = "generic"; };
+        apple_m1 = (mkSimpleCpuModel "apple-m1") // { gnu = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc"; };
+        apple_m2 = (mkSimpleCpuModel "apple-m2") // { gnu = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc"; };
         cortex_a53 = mkSimpleCpuModel "cortex-a53";
         neoverse_n1 = mkSimpleCpuModel {
           gnu = "armv8-a";
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 873c3c7fc7f5..58aca1074cad 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -67,8 +67,10 @@ rec {
       # TODO reenable once manual-config's config actually builds a .dtb and this is checked to be working
       #DTB = true;
     };
-    gcc = {
-      arch = "armv5te";
+    cpuModel = {
+      gnu = "armv5te";
+      llvm = "armv5te";
+      zig = "armv5te";
     };
   };
 
@@ -180,8 +182,10 @@ rec {
       target = "uImage";
       DTB = true; # Beyond 3.10
     };
-    gcc = {
-      arch = "armv5te";
+    cpuModel = {
+      gnu = "armv5te";
+      llvm = "armv5te";
+      zig = "armv5te";
     };
   };
 
@@ -200,11 +204,13 @@ rec {
       '';
       target = "zImage";
     };
-    gcc = {
-      # https://en.wikipedia.org/wiki/Raspberry_Pi#Specifications
-      arch = "armv6kz";
-      fpu = "vfpv2";
+    # https://en.wikipedia.org/wiki/Raspberry_Pi#Specifications
+    cpuModel = {
+      gnu = "armv6kz";
+      llvm = "armv6";
+      zig = "armv6";
     };
+    fpu = "vfpv2";
   };
 
   # Legacy attribute, for compatibility with existing configs only.
@@ -212,8 +218,10 @@ rec {
 
   # Nvidia Bluefield 2 (w. crypto support)
   bluefield2 = {
-    gcc = {
-      arch = "armv8-a+fp+simd+crc+crypto";
+    cpuModel = {
+      gnu = "armv8-a+fp+simd+crc+crypto";
+      llvm = "armv8-a+fp+simd+crc+crypto";
+      zig = "armv8-a+fp+simd+crc+crypto";
     };
   };
 
@@ -227,10 +235,12 @@ rec {
       autoModules = false;
       DTB = true;
     };
-    gcc = {
-      fpu = "neon";
-      cpu = "cortex-a9";
+    cpuModel = {
+      gnu = "cortex-a9";
+      llvm = "cortex-a9";
+      zig = "cortex-a9";
     };
+    fpu = "neon";
   };
 
   zero-sugar = {
@@ -243,11 +253,13 @@ rec {
       preferBuiltin = true;
       target = "zImage";
     };
-    gcc = {
-      cpu = "cortex-a7";
-      fpu = "neon-vfpv4";
-      float-abi = "hard";
+    cpuModel = {
+      gnu = "cortex-a7";
+      llvm = "cortex-a7";
+      zig = "cortex-a7";
     };
+    fpu = "neon-vfpv4";
+    float-abi = "hard";
   };
 
   utilite = {
@@ -269,10 +281,12 @@ rec {
       target = "uImage";
       DTB = true;
     };
-    gcc = {
-      cpu = "cortex-a9";
-      fpu = "neon";
+    cpuModel = {
+      gnu = "cortex-a9";
+      llvm = "cortex-a9";
+      zig = "cortex-a9";
     };
+    fpu = "neon";
   };
 
   guruplug = lib.recursiveUpdate sheevaplug {
@@ -296,11 +310,13 @@ rec {
   # https://developer.android.com/ndk/guides/abis#v7a
   armv7a-android = {
     linux-kernel.name = "armeabi-v7a";
-    gcc = {
-      arch = "armv7-a";
-      float-abi = "softfp";
-      fpu = "vfpv3-d16";
+    cpuModel = {
+      gnu = "armv7-a";
+      llvm = "armv7-a";
+      zig = "armv7-a";
     };
+    float-abi = "softfp";
+    fpu = "vfpv3-d16";
   };
 
   armv7l-hf-multiplatform = {
@@ -333,7 +349,7 @@ rec {
         KS8851_MLL y
       '';
     };
-    gcc = {
+    cpuModel = {
       # Some table about fpu flags:
       # http://community.arm.com/servlet/JiveServlet/showImage/38-1981-3827/blogentry-103749-004812900+1365712953_thumb.png
       # Cortex-A5: -mfpu=neon-fp16
@@ -347,13 +363,15 @@ rec {
 
       # vfpv3-d16 is what Debian uses and seems to be the best compromise: NEON is not supported in e.g. Scaleway or Tegra 2,
       # and the above page suggests NEON is only an improvement with hand-written assembly.
-      arch = "armv7-a";
-      fpu = "vfpv3-d16";
+      gnu = "armv7-a";
+      llvm = "armv7-a";
+      zig = "armv7-a";
 
       # For Raspberry Pi the 2 the best would be:
       #   cpu = "cortex-a7";
       #   fpu = "neon-vfpv4";
     };
+    fpu = "vfpv3-d16";
   };
 
   aarch64-multiplatform = {
@@ -386,16 +404,15 @@ rec {
       '';
       target = "Image";
     };
-    gcc = {
-      arch = "armv8-a";
+    cpuModel = {
+      gnu = "armv8-a";
+      llvm = "armv8-a";
+      zig = "armv8-a";
     };
   };
 
   apple-m1 = {
-    gcc = {
-      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
-      cpu = "apple-a13";
-    };
+    cpuModel = "apple_m1";
   };
 
   ##
@@ -406,10 +423,12 @@ rec {
     linux-kernel = {
       name = "ben_nanonote";
     };
-    gcc = {
-      arch = "mips32";
-      float = "soft";
+    cpuModel = {
+      gnu = "mips32";
+      llvm = "mips32";
+      zig = "mips32";
     };
+    float = "soft";
   };
 
   fuloong2f_n32 = {
@@ -483,20 +502,22 @@ rec {
       '';
       target = "vmlinux";
     };
-    gcc = {
-      arch = "loongson2f";
-      float = "hard";
-      abi = "n32";
+    cpuModel = {
+      gnu = "loongson2f";
+      llvm = "loongson2f";
+      zig = "loongson2f";
     };
+    float = "hard";
+    abi = "n32";
   };
 
   # can execute on 32bit chip
-  gcc_mips32r2_o32 = { gcc = { arch = "mips32r2"; abi =  "32"; }; };
-  gcc_mips32r6_o32 = { gcc = { arch = "mips32r6"; abi =  "32"; }; };
-  gcc_mips64r2_n32 = { gcc = { arch = "mips64r2"; abi = "n32"; }; };
-  gcc_mips64r6_n32 = { gcc = { arch = "mips64r6"; abi = "n32"; }; };
-  gcc_mips64r2_64  = { gcc = { arch = "mips64r2"; abi =  "64"; }; };
-  gcc_mips64r6_64  = { gcc = { arch = "mips64r6"; abi =  "64"; }; };
+  gcc_mips32r2_o32 = { cpuModel = { gnu = "mips32r2"; llvm = "mips32r2"; zig = "mips32r2"; }; abi =  "32"; };
+  gcc_mips32r6_o32 = { cpuModel = { gnu = "mips32r6"; llvm = "mips32r6"; zig = "mips32r2"; }; abi =  "32"; };
+  gcc_mips64r2_n32 = { cpuModel = { gnu = "mips64r2"; llvm = "mips64r2"; zig = "mips64r2"; }; abi = "n32"; };
+  gcc_mips64r6_n32 = { cpuModel = { gnu = "mips64r6"; llvm = "mips64r6"; zig = "mips64r6"; }; abi = "n32"; };
+  gcc_mips64r2_64  = { cpuModel = { gnu = "mips64r2"; llvm = "mips64r2"; zig = "mips64r2"; }; abi =  "64"; };
+  gcc_mips64r6_64  = { cpuModel = { gnu = "mips64r6"; llvm = "mips64r6"; zig = "mips64r6"; }; abi =  "64"; };
 
   # based on:
   #   https://www.mail-archive.com/qemu-discuss@nongnu.org/msg05179.html
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index bb36ad4cb44d..c6c04dc8d71b 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -152,6 +152,7 @@ let
         x86-64-v2 = versionAtLeast ccVersion "11.0";
         x86-64-v3 = versionAtLeast ccVersion "11.0";
         x86-64-v4 = versionAtLeast ccVersion "11.0";
+        generic   = false;
 
         # Intel
         skylake        = true;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d4d5ee46638a..0b70a3c0ad2d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -414,8 +414,8 @@ else let
       enableParallelInstalling = attrs.enableParallelInstalling or true;
     } // optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
       NIX_HARDENING_ENABLE = builtins.concatStringsSep " " enabledHardeningOptions;
-    } // optionalAttrs (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform ? gcc.arch) {
-      requiredSystemFeatures = attrs.requiredSystemFeatures or [] ++ [ "gccarch-${stdenv.hostPlatform.gcc.arch}" ];
+    } // optionalAttrs (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform ? cpuModel && stdenv.hostPlatform.cpuModel.gnu != "generic") {
+      requiredSystemFeatures = attrs.requiredSystemFeatures or [] ++ [ "gccarch-${stdenv.hostPlatform.cpuModel.gnu}" ];
     } // optionalAttrs (stdenv.buildPlatform.isDarwin) (
       let
         allDependencies = concatLists (concatLists dependencies);
