From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux Kernel Toolchain Selection Fixes
Date: Mon, 21 Apr 2025 05:04:41 +0000
Message-ID: <390631.c2817641155@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631#issuecomment-2817641155
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this diff on top of this:
```diff
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 08d2291d686c..d1a7565f5dbf 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -511,7 +511,7 @@ let
         DRM_AMD_DC_DCN = lib.mkIf (with stdenv.hostPlatform; isx86 || isPower64) (
           whenBetween "5.11" "6.4" yes
         );
-        DRM_AMD_DC_FP = whenAtLeast "6.4" yes;
+        DRM_AMD_DC_FP = lib.mkIf (!stdenv.cc.isClang) (whenAtLeast "6.4" yes);
         DRM_AMD_DC_HDCP = whenBetween "5.5" "6.4" yes;
         DRM_AMD_DC_SI = whenAtLeast "5.10" yes;

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 77bebfa4a9e9..2f4854fb7266 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -112,9 +112,7 @@ let
     rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc
       # Cargo is broken for cross-compilation. See here for context:
       # pkgs/development/compilers/rust/cargo.nix
-      && !(stdenv.hostPlatform.isx86 && stdenv.buildPlatform != stdenv.hostPlatform)
-      # Bindgen and clang don't get along right now.
-      && !stdenv.cc.isClang;
+      && !(stdenv.hostPlatform.isx86 && stdenv.buildPlatform != stdenv.hostPlatform);

     features = kernelFeatures; # Ensure we know of all extra patches, etc.
   };
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 0b590ad798dd..2b91cdd0aa87 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -459,6 +459,7 @@ let
     "HOSTAR=${buildPackages.stdenv.cc.bintools}/bin/${buildPackages.stdenv.cc.targetPrefix}ar"
     "HOSTLD=${buildPackages.stdenv.cc.bintools}/bin/${buildPackages.stdenv.cc.targetPrefix}ld"
     "ARCH=${stdenv.hostPlatform.linuxArch}"
+    "CFLAGS=-Wno-unused-command-line-argument"
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ] ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [])
```
I get this error:
```
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf.h                                                                                                             21:59:57 [88/1969]
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/btf.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_common.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_legacy.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_helpers.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_tracing.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_endian.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_core_read.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/skel_internal.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_version.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/usdt.bpf.h
linux>   INSTALL /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_helper_defs.h
linux>   INSTALL libbpf_headers
linux>   MKDIR     /build/linux-6.12.21/build/tools/bpf/resolve_btfids//libsubcmd
linux>   CC      /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libsubcmd/exec-cmd.o
linux> exec-cmd.c:2:10: fatal error: linux/compiler.h: No such file or directory
linux>     2 | #include <linux/compiler.h>
linux>       |          ^~~~~~~~~~~~~~~~~~
linux> compilation terminated.
linux> make[6]: *** [/build/linux-6.12.21/tools/build/Makefile.build:106: /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libsubcmd/exec-cmd.o] Error 1
linux> make[5]: *** [Makefile:78: /build/linux-6.12.21/build/tools/bpf/resolve_btfids/libsubcmd/libsubcmd-in.o] Error 2
linux> make[4]: *** [Makefile:58: /build/linux-6.12.21/build/tools/bpf/resolve_btfids//libsubcmd/libsubcmd.a] Error 2
linux> make[3]: *** [Makefile:76: bpf/resolve_btfids] Error 2
linux> make[2]: *** [/build/linux-6.12.21/Makefile:1378: tools/bpf/resolve_btfids] Error 2
linux> make[1]: *** [/build/linux-6.12.21/Makefile:224: __sub-make] Error 2
linux> make[1]: Leaving directory '/build/linux-6.12.21/build'
linux> make: *** [Makefile:224: __sub-make] Error 2
```
