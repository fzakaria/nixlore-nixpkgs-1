From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lib/systems: move kernel configuration out of the platform structure
Date: Wed, 25 Jun 2025 14:28:50 +0000
Message-ID: <419895.patch.86e50ec95b52@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/86e50ec95b52d4f6fd69bcad1b9006f0154c772f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, you need to override `stdenv.hostPlatform` to request a
compressed kernel on AArch64, and the kernel configuration is split
between the central structured configuration and string snippets in
platform definitions. This has consequently made the latter bitrot
terribly. Since the platform‐specific logic is now very limited after
cleaning up the detritus, we can move it into the kernel derivation
and expose the relevant configuration there for anyone who wants to
customize it further or needs to read it out.

By itself, this commit should hopefully be zero rebuilds.
---
 doc/release-notes/rl-2511.section.md          |   7 ++
 lib/systems/default.nix                       |   7 +-
 lib/systems/platforms.nix                     | 109 +-----------------
 nixos/modules/hardware/device-tree.nix        |   3 +-
 nixos/modules/installer/netboot/netboot.nix   |   2 +-
 nixos/modules/system/activation/top-level.nix |   4 +-
 .../generations-dir/generations-dir.nix       |   1 -
 nixos/release.nix                             |   2 +-
 pkgs/build-support/vm/default.nix             |   2 +-
 .../linux/kernel/common-config.nix            |   2 +-
 pkgs/os-specific/linux/kernel/generic.nix     |  50 ++++++--
 .../linux/kernel/manual-config.nix            |  33 ++++--
 12 files changed, 84 insertions(+), 138 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index fad933426d17..97f1a96d5894 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -20,6 +20,13 @@
 - `space-orbit` package has been removed due to lack of upstream maintenance. Debian upstream stopped tracking it in 2011.
 - `command-not-found` package is now disabled by default; it works only for nix-channels based systems, and requires setup for it to work.
 
+- Linux kernel configuration has been moved out of the `linux-kernel` field of the platform structure into the kernel builders:
+  - `linux-kernel.name` has been removed.
+  - `linux-kernel.target` is available as the `target` parameter and passthru attribute on the kernel builders.
+  - `linux-kernel.installTarget` has been removed, as it should not be necessary to customize.
+  - `linux-kernel.DTB` is available as the `buildDTBs` parameter and passthru attribute on the kernel builders.
+  - `linux-kernel.{autoModules,preferBuiltin,extraConfig}` were already available as kernel builder parameters.
+
 - The ARMv5 Linux kernel build now uses a standard configuration and generates a standard compressed image instead of the deprecated legacy U‐Boot image format.
   `lib.systems.{examples,platforms}.{sheevaplug,pogoplug4}` have been unified into `lib.systems.examples.armv5tel-multiplatform`.
   Note that there is no official support for ARMv5 and it is not possible to build even a simple NixOS configuration out of the box.
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 6f5be39d29ac..a17e40bc0e33 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -266,12 +266,10 @@ let
           inherit
             (
               {
-                linux-kernel = args.linux-kernel or { };
                 gcc = args.gcc or { };
               }
               // platforms.select final
             )
-            linux-kernel
             gcc
             ;
 
@@ -564,6 +562,11 @@ let
           };
         };
     in
+    # TODO: Remove in 26.05.
+    assert
+      args ? linux-kernel
+      -> throw "lib.systems.elaborate: linux-kernel has been removed; see the 25.11 release notes";
+
     assert final.useAndroidPrebuilt -> final.isAndroid;
     assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
       final.parsed.abi.assertions or [ ]
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 1908d83522be..f3d964125f94 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -3,60 +3,15 @@
 # targetPlatform, etc) containing at least the minimal set of attrs
 # required (see types.parsedPlatform in lib/systems/parse.nix).  This
 # file takes an already-valid platform and further elaborates it with
-# optional fields; currently these are: linux-kernel, gcc, and rustc.
+# optional fields; currently these are: gcc, and rustc.
 
 { lib }:
 rec {
-  pc = {
-    linux-kernel = {
-      baseConfig = "defconfig";
-      # Build whatever possible as a module, if not stated in the extra config.
-      autoModules = true;
-      target = "bzImage";
-    };
-  };
-
-  powernv = {
-    linux-kernel = {
-      baseConfig = "powernv_defconfig";
-      target = "vmlinux";
-      autoModules = true;
-      # avoid driver/FS trouble arising from unusual page size
-      extraConfig = ''
-        PPC_64K_PAGES n
-        PPC_4K_PAGES y
-
-        ATA_SFF y
-        VIRTIO_MENU y
-      '';
-    };
-  };
-
   ##
   ## ARM
   ##
 
-  armv5tel-multiplatform = {
-    linux-kernel = {
-      baseConfig = "multi_v5_defconfig";
-      DTB = true;
-      autoModules = true;
-      preferBuiltin = true;
-      target = "zImage";
-    };
-    gcc = {
-      arch = "armv5te";
-    };
-  };
-
   raspberrypi = {
-    linux-kernel = {
-      baseConfig = "bcm2835_defconfig";
-      DTB = true;
-      autoModules = true;
-      preferBuiltin = true;
-      target = "zImage";
-    };
     gcc = {
       # https://en.wikipedia.org/wiki/Raspberry_Pi#Specifications
       arch = "armv6kz";
@@ -99,13 +54,6 @@ rec {
   };
 
   armv7l-hf-multiplatform = {
-    linux-kernel = {
-      baseConfig = "defconfig";
-      DTB = true;
-      autoModules = true;
-      preferBuiltin = true;
-      target = "zImage";
-    };
     gcc = {
       # Some table about fpu flags:
       # http://community.arm.com/servlet/JiveServlet/showImage/38-1981-3827/blogentry-103749-004812900+1365712953_thumb.png
@@ -130,18 +78,6 @@ rec {
   };
 
   aarch64-multiplatform = {
-    linux-kernel = {
-      baseConfig = "defconfig";
-      DTB = true;
-      autoModules = true;
-      preferBuiltin = true;
-      extraConfig = ''
-        # The default (=y) forces us to have the XHCI firmware available in initrd,
-        # which our initrd builder can't currently do easily.
-        USB_XHCI_TEGRA m
-      '';
-      target = "Image";
-    };
     gcc = {
       arch = "armv8-a";
     };
@@ -215,16 +151,6 @@ rec {
   ## Other
   ##
 
-  riscv-multiplatform = {
-    linux-kernel = {
-      target = "Image";
-      autoModules = true;
-      preferBuiltin = true;
-      baseConfig = "defconfig";
-      DTB = true;
-    };
-  };
-
   loongarch64-multiplatform = {
     gcc = {
       # https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements
@@ -236,13 +162,6 @@ rec {
       # https://github.com/llvm/llvm-project/pull/132173
       cmodel = "medium";
     };
-    linux-kernel = {
-      target = "vmlinuz.efi";
-      autoModules = true;
-      preferBuiltin = true;
-      baseConfig = "defconfig";
-      DTB = true;
-    };
   };
 
   # This function takes a minimally-valid "platform" and returns an
@@ -250,23 +169,11 @@ rec {
   # included in the platform in order to further elaborate it.
   select =
     platform:
-    # x86
-    if platform.isx86 then
-      pc
+    if platform.isAarch32 && platform.parsed.cpu.version or null == "6" then
+      raspberrypi
 
-    # ARM
-    else if platform.isAarch32 then
-      let
-        version = platform.parsed.cpu.version or null;
-      in
-      if version == null then
-        pc
-      else if lib.versionOlder version "6" then
-        armv5tel-multiplatform
-      else if lib.versionOlder version "7" then
-        raspberrypi
-      else
-        armv7l-hf-multiplatform
+    else if platform.isAarch32 && platform.parsed.cpu.version or null == "7" then
+      armv7l-hf-multiplatform
 
     else if platform.isAarch64 then
       if platform.isDarwin then apple-m1 else aarch64-multiplatform
@@ -274,15 +181,9 @@ rec {
     else if platform.isLoongArch64 then
       loongarch64-multiplatform
 
-    else if platform.isRiscV then
-      riscv-multiplatform
-
     else if platform.parsed.cpu == lib.systems.parse.cpuTypes.mipsel then
       (import ./examples.nix { inherit lib; }).mipsel-linux-gnu
 
-    else if platform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
-      powernv
-
     else
       { };
 }
diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 98c7bf1302d0..5399e83d8ee1 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -122,7 +122,8 @@ in
   options = {
     hardware.deviceTree = {
       enable = lib.mkOption {
-        default = pkgs.stdenv.hostPlatform.linux-kernel.DTB or false;
+        default = config.boot.kernelPackages.kernel.buildDTBs;
+        defaultText = lib.literalExpression "config.boot.kernelPackages.kernel.buildDTBs";
         type = lib.types.bool;
         description = ''
           Build device tree files. These are used to describe the
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 4da2c2c82cbb..dc4d043715a7 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -110,7 +110,7 @@ with lib;
       #!ipxe
       # Use the cmdline variable to allow the user to specify custom kernel params
       # when chainloading this script from other iPXE scripts like netboot.xyz
-      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams} ''${cmdline}
+      kernel ${config.boot.kernelPackages.kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams} ''${cmdline}
       initrd initrd
       boot
     '';
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 56e97d3fdea9..29d8e98551e4 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -142,8 +142,8 @@ in
 
     system.boot.loader.kernelFile = mkOption {
       internal = true;
-      default = pkgs.stdenv.hostPlatform.linux-kernel.target;
-      defaultText = literalExpression "pkgs.stdenv.hostPlatform.linux-kernel.target";
+      default = config.boot.kernelPackages.kernel.target;
+      defaultText = literalExpression "config.boot.kernelPackages.kernel.target";
       type = types.str;
       description = ''
         Name of the kernel file to be passed to the bootloader.
diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
index 75d83d3190a3..705778c99e8c 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
@@ -66,7 +66,6 @@ in
 
     system.build.installBootLoader = generationsDirBuilder;
     system.boot.loader.id = "generationsDir";
-    system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.linux-kernel.target;
 
   };
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index 5b26b69eca5b..8f73fb3f362f 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -155,7 +155,7 @@ let
         modules = makeModules module { };
       };
       build = configEvaled.config.system.build;
-      kernelTarget = configEvaled.pkgs.stdenv.hostPlatform.linux-kernel.target;
+      kernelTarget = build.kernel.target;
     in
     configEvaled.pkgs.symlinkJoin {
       name = "netboot";
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 95bb2d6ea3c4..2ee0a18e3e06 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -3,7 +3,7 @@
   pkgs,
   customQemu ? null,
   kernel ? pkgs.linux,
-  img ? pkgs.stdenv.hostPlatform.linux-kernel.target,
+  img ? kernel.target,
   storeDir ? builtins.storeDir,
   rootModules ? [
     "virtio_pci"
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2e233e073177..6b568be4127b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1060,7 +1060,7 @@ let
         useZstd = stdenv.buildPlatform.is64bit && lib.versionAtLeast version "5.9";
       in
       {
-        # stdenv.hostPlatform.linux-kernel.target assumes uncompressed on RISC-V.
+        # The default target assumes uncompressed on RISC-V.
         KERNEL_UNCOMPRESSED = lib.mkIf stdenv.hostPlatform.isRiscV yes;
         KERNEL_XZ = lib.mkIf (!stdenv.hostPlatform.isRiscV && !useZstd) yes;
         KERNEL_ZSTD = lib.mkIf (
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 41cea206d599..e311630df9a5 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -30,7 +30,16 @@ let
       version,
 
       # Allows overriding the default defconfig
-      defconfig ? null,
+      # TODO: Reconsider some of these defaults?
+      defconfig ?
+        if stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.parsed.cpu.version or null == "5" then
+          "multi_v5_defconfig"
+        else if stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.parsed.cpu.version or null == "6" then
+          "bcm2835_defconfig"
+        else if stdenv.hostPlatform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
+          "powernv_defconfig"
+        else
+          "defconfig",
 
       # Legacy overrides to the intermediate kernel config, as string
       extraConfig ? "",
@@ -72,9 +81,11 @@ let
       isLibre ? false,
       isHardened ? false,
 
-      # easy overrides to stdenv.hostPlatform.linux-kernel members
-      autoModules ? stdenv.hostPlatform.linux-kernel.autoModules,
-      preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false,
+      autoModules ? true,
+      # TODO: Remove this default?
+      preferBuiltin ?
+        stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isLoongArch64,
+
       kernelArch ? stdenv.hostPlatform.linuxArch,
       kernelTests ? { },
 
@@ -133,7 +144,25 @@ let
         configfile.moduleStructuredConfig.intermediateNixConfig
         # extra config in legacy string format
         + extraConfig
-        + stdenv.hostPlatform.linux-kernel.extraConfig or "";
+        + (
+          if stdenv.hostPlatform.isAarch64 then
+            ''
+              # The default (=y) forces us to have the XHCI firmware available in initrd,
+              # which our initrd builder can't currently do easily.
+              USB_XHCI_TEGRA m
+            ''
+          else if stdenv.hostPlatform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
+            # avoid driver/FS trouble arising from unusual page size
+            ''
+              PPC_64K_PAGES n
+              PPC_4K_PAGES y
+
+              ATA_SFF y
+              VIRTIO_MENU y
+            ''
+          else
+            ""
+        );
 
       structuredConfigFromPatches = map (
         {
@@ -196,14 +225,9 @@ let
         RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
         # e.g. "defconfig"
-        kernelBaseConfig =
-          if defconfig != null then defconfig else stdenv.hostPlatform.linux-kernel.baseConfig;
+        kernelBaseConfig = defconfig;
 
-        makeFlags =
-          lib.optionals (
-            stdenv.hostPlatform.linux-kernel ? makeFlags
-          ) stdenv.hostPlatform.linux-kernel.makeFlags
-          ++ extraMakeFlags;
+        makeFlags = extraMakeFlags;
 
         postPatch =
           kernel.postPatch
@@ -272,6 +296,8 @@ let
 
       kernel = (callPackage ./manual-config.nix { inherit lib stdenv buildPackages; }) (
         basicArgs
+        // lib.optionalAttrs (args ? target) { inherit (args) target; }
+        // lib.optionalAttrs (args ? buildDTBs) { inherit (args) buildDTBs; }
         // {
           inherit
             kernelPatches
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c4ea0e717599..2adf41bb8594 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -63,6 +63,19 @@ lib.makeOverridable (
     kernelPatches ? [ ],
     # The kernel .config file
     configfile,
+    target ?
+      if stdenv.hostPlatform.isx86 then
+        "bzImage"
+      else if stdenv.hostPlatform.isAarch32 then
+        "zImage"
+      else if stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV then
+        "Image"
+      else if stdenv.hostPlatform.isLoongArch64 then
+        "vmlinuz.efi"
+      else
+        "vmlinux",
+    buildDTBs ?
+      stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isLoongArch64,
     # Manually specified nixexpr representing the config
     # If unspecified, this will be autodetected from the .config
     config ? lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
@@ -106,7 +119,7 @@ lib.makeOverridable (
       ;
 
     drvAttrs =
-      config_: kernelConf: kernelPatches: configfile:
+      config_:
       let
         config =
           let
@@ -132,7 +145,7 @@ lib.makeOverridable (
         isModular = config.isYes "MODULES";
         withRust = config.isYes "RUST";
 
-        buildDTBs = kernelConf.DTB or false;
+        inherit buildDTBs;
 
         # Dependencies that are required to build kernel modules
         moduleBuildDependencies =
@@ -164,6 +177,8 @@ lib.makeOverridable (
             config
             kernelPatches
             configfile
+            target
+            buildDTBs
             moduleBuildDependencies
             stdenv
             ;
@@ -301,7 +316,7 @@ lib.makeOverridable (
         buildFlags =
           [
             "KBUILD_BUILD_VERSION=1-NixOS"
-            kernelConf.target
+            target
             "vmlinux" # for "perf" and things like that
           ]
           ++ optional isModular "modules"
@@ -381,13 +396,9 @@ lib.makeOverridable (
 
         # Some image types need special install targets
         installTargets = [
-          (kernelConf.installTarget or (
+          (
             if
-              (
-                kernelConf.target == "zImage"
-                || kernelConf.target == "Image.gz"
-                || kernelConf.target == "vmlinuz.efi"
-              )
+              (target == "zImage" || target == "Image.gz" || target == "vmlinuz.efi")
               && builtins.elem stdenv.hostPlatform.linuxArch [
                 "arm"
                 "arm64"
@@ -399,7 +410,6 @@ lib.makeOverridable (
             else
               "install"
           )
-          )
         ];
 
         # We remove a bunch of stuff that is symlinked from other places to save space,
@@ -520,13 +530,12 @@ lib.makeOverridable (
         # https://github.com/NixOS/nixpkgs/issues/321667
         "LD=${stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ld"
       ]
-      ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [ ])
       ++ extraMakeFlags;
   in
 
   stdenv.mkDerivation (
     builtins.foldl' lib.recursiveUpdate { } [
-      (drvAttrs config stdenv.hostPlatform.linux-kernel kernelPatches configfile)
+      (drvAttrs config)
       {
         inherit pname version;
 
