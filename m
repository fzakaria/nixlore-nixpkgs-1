From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system: drop requiredKernelConfig
Date: Fri, 19 Jul 2024 14:00:41 +0000
Message-ID: <328442.patch.9ac8c5a0cb75@nixpkgs.nixlore.dev>
In-Reply-To: <328442@nixpkgs.nixlore.dev>
References: <328442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328442/commits/9ac8c5a0cb75f6ff6875c1786696cac0a4fcc4df
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like no kernel actually uses these checks
and instead there is a features set in `pkgs/os-specific/linux/kernel/common-config.nix`.
---
 nixos/modules/config/swap.nix                 |  4 --
 nixos/modules/programs/criu.nix               |  3 --
 nixos/modules/programs/systemtap.nix          |  3 --
 nixos/modules/services/hardware/udev.nix      |  6 ---
 .../services/system/zram-generator.nix        |  4 --
 nixos/modules/system/boot/kernel.nix          | 41 ++++---------------
 .../boot/loader/systemd-boot/systemd-boot.nix |  4 --
 nixos/modules/system/boot/stage-1.nix         |  5 ---
 nixos/modules/system/boot/systemd.nix         |  7 ----
 .../modules/testing/test-instrumentation.nix  |  6 ---
 nixos/modules/virtualisation/qemu-vm.nix      | 21 ----------
 nixos/modules/virtualisation/waydroid.nix     |  6 ---
 nixos/modules/virtualisation/xen-dom0.nix     | 21 ----------
 nixos/tests/virtualbox.nix                    |  5 ---
 14 files changed, 7 insertions(+), 129 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index e945e18b1f25..44d86d32e870 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -239,10 +239,6 @@ in
         else [ ])
       config.swapDevices;
 
-    system.requiredKernelConfig = [
-      (config.lib.kernelConfig.isYes "SWAP")
-    ];
-
     # Create missing swapfiles.
     systemd.services =
       let
diff --git a/nixos/modules/programs/criu.nix b/nixos/modules/programs/criu.nix
index 492a158923cb..7bf43f0f0768 100644
--- a/nixos/modules/programs/criu.nix
+++ b/nixos/modules/programs/criu.nix
@@ -15,9 +15,6 @@ in {
     };
   };
   config = lib.mkIf cfg.enable {
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "CHECKPOINT_RESTORE")
-    ];
     boot.kernel.features.criu = true;
     environment.systemPackages = [ pkgs.criu ];
   };
diff --git a/nixos/modules/programs/systemtap.nix b/nixos/modules/programs/systemtap.nix
index e61e255e5221..3c1152f4140b 100644
--- a/nixos/modules/programs/systemtap.nix
+++ b/nixos/modules/programs/systemtap.nix
@@ -15,9 +15,6 @@ in {
     };
   };
   config = lib.mkIf cfg.enable {
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "DEBUG")
-    ];
     boot.kernel.features.debug = true;
     environment.systemPackages = [
       config.boot.kernelPackages.systemtap
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index a532f629efd0..327c2f0f111a 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -415,12 +415,6 @@ in
       "modprobe.d/firmware.conf".text = "options firmware_class path=${config.hardware.firmware}/lib/firmware";
     };
 
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isEnabled "UNIX")
-      (isYes "INOTIFY_USER")
-      (isYes "NET")
-    ];
-
     system.activationScripts.udevd = lib.mkIf config.boot.kernel.enable ''
       # The deprecated hotplug uevent helper is not used anymore
       if [ -e /proc/sys/kernel/hotplug ]; then
diff --git a/nixos/modules/services/system/zram-generator.nix b/nixos/modules/services/system/zram-generator.nix
index 987f1775cccc..72ae71a25c41 100644
--- a/nixos/modules/services/system/zram-generator.nix
+++ b/nixos/modules/services/system/zram-generator.nix
@@ -26,10 +26,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isEnabled "ZRAM")
-    ];
-
     systemd.packages = [ cfg.package ];
     systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
 
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 4854119b2538..3e0a186f5029 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -237,30 +237,18 @@ in
         kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
       in modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
     };
-
-    system.requiredKernelConfig = mkOption {
-      default = [];
-      example = literalExpression ''
-        with config.lib.kernelConfig; [
-          (isYes "MODULES")
-          (isEnabled "FB_CON_DECOR")
-          (isEnabled "BLK_DEV_INITRD")
-        ]
-      '';
-      internal = true;
-      type = types.listOf types.attrs;
-      description = ''
-        This option allows modules to specify the kernel config options that
-        must be set (or unset) for the module to work. Please use the
-        lib.kernelConfig functions to build list elements.
-      '';
-    };
-
   };
 
 
   ###### implementation
 
+  imports = [
+    (mkRemovedOptionModule [ "system" "requiredKernelConfig" ] ''
+      The option ‘boot.requiredKernelConfig’ has been removed. Please use
+      ‘boot.kernel.features’ instead.
+    '')
+  ];
+
   config = mkMerge
     [ (mkIf config.boot.initrd.enable {
         boot.initrd.availableKernelModules =
@@ -417,21 +405,6 @@ in
             configLine = "CONFIG_${option}=n";
           };
         };
-
-        # The config options that all modules can depend upon
-        system.requiredKernelConfig = with config.lib.kernelConfig;
-          [
-            # !!! Should this really be needed?
-            (isYes "MODULES")
-            (isYes "BINFMT_ELF")
-          ] ++ (optional (randstructSeed != "") (isYes "GCC_PLUGIN_RANDSTRUCT"));
-
-        # nixpkgs kernels are assumed to have all required features
-        assertions = if config.boot.kernelPackages.kernel ? features then [] else
-          let cfg = config.boot.kernelPackages.kernel.config; in map (attrs:
-            { assertion = attrs.assertion cfg; inherit (attrs) message; }
-          ) config.system.requiredKernelConfig;
-
       })
 
     ];
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 6cab35820c88..647c3471980d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -437,10 +437,6 @@ in {
       build.installBootLoader = finalSystemdBootBuilder;
 
       boot.loader.id = "systemd-boot";
-
-      requiredKernelConfig = with config.lib.kernelConfig; [
-        (isYes "EFI_STUB")
-      ];
     };
   };
 }
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index b3237aa7f04e..d1d22e5eab7a 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -718,11 +718,6 @@ in
       (mkIf (!config.boot.initrd.systemd.enable) { inherit initialRamdisk; })
     ];
 
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "TMPFS")
-      (isYes "BLK_DEV_INITRD")
-    ];
-
     boot.initrd.supportedFilesystems = map (fs: fs.fsType) fileSystems;
   };
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c7f3e5845f54..76f389d012a0 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -625,13 +625,6 @@ in
       };
 
 
-    system.requiredKernelConfig = map config.lib.kernelConfig.isEnabled
-      [ "DEVTMPFS" "CGROUPS" "INOTIFY_USER" "SIGNALFD" "TIMERFD" "EPOLL" "NET"
-        "SYSFS" "PROC_FS" "FHANDLE" "CRYPTO_USER_API_HASH" "CRYPTO_HMAC"
-        "CRYPTO_SHA256" "DMIID" "AUTOFS_FS" "TMPFS_POSIX_ACL"
-        "TMPFS_XATTR" "SECCOMP"
-      ];
-
     # Generate timer units for all services that have a ‘startAt’ value.
     systemd.timers =
       mapAttrs (name: service:
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 0f551dcbd63b..90b8e4f5a32e 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -204,12 +204,6 @@ in
     networking.defaultGateway = mkOverride 150 null;
     networking.nameservers = mkOverride 150 [ ];
 
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "SERIAL_8250_CONSOLE")
-      (isYes "SERIAL_8250")
-      (isEnabled "VIRTIO_CONSOLE")
-    ];
-
     networking.usePredictableInterfaceNames = false;
 
     # Make it easy to log in as root when running the test interactively.
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index b48f9e64c235..d84e939655bc 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1255,27 +1255,6 @@ in
     networking.dhcpcd.extraConfig = "noarp";
 
     networking.usePredictableInterfaceNames = false;
-
-    system.requiredKernelConfig = with config.lib.kernelConfig;
-      [ (isEnabled "VIRTIO_BLK")
-        (isEnabled "VIRTIO_PCI")
-        (isEnabled "VIRTIO_NET")
-        (isEnabled "EXT4_FS")
-        (isEnabled "NET_9P_VIRTIO")
-        (isEnabled "9P_FS")
-        (isYes "BLK_DEV")
-        (isYes "PCI")
-        (isYes "NETDEVICES")
-        (isYes "NET_CORE")
-        (isYes "INET")
-        (isYes "NETWORK_FILESYSTEMS")
-      ] ++ optionals (!cfg.graphics) [
-        (isYes "SERIAL_8250_CONSOLE")
-        (isYes "SERIAL_8250")
-      ] ++ optionals (cfg.writableStore) [
-        (isEnabled "OVERLAY_FS")
-      ];
-
   };
 
   # uses types of services/x11/xserver.nix
diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index ae4555f3a672..e8bb5deacfee 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -29,12 +29,6 @@ in
       message = "Waydroid needs user namespace support to work properly";
     };
 
-    system.requiredKernelConfig = [
-      (kCfg.isEnabled "ANDROID_BINDER_IPC")
-      (kCfg.isEnabled "ANDROID_BINDERFS")
-      (kCfg.isEnabled "MEMFD_CREATE")
-    ];
-
     /* NOTE: we always enable this flag even if CONFIG_PSI_DEFAULT_DISABLED is not on
       as reading the kernel config is not always possible and on kernels where it's
       already on it will be no-op
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 2cc82c910110..d32b5d887f00 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -705,27 +705,6 @@ in
       '';
     };
 
-    # Domain 0 requires a pvops-enabled kernel.
-    # All NixOS kernels come with this enabled by default; this is merely a sanity check.
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "XEN")
-      (isYes "X86_IO_APIC")
-      (isYes "ACPI")
-      (isYes "XEN_DOM0")
-      (isYes "PCI_XEN")
-      (isYes "XEN_DEV_EVTCHN")
-      (isYes "XENFS")
-      (isYes "XEN_COMPAT_XENFS")
-      (isYes "XEN_SYS_HYPERVISOR")
-      (isYes "XEN_GNTDEV")
-      (isYes "XEN_BACKEND")
-      (isModule "XEN_NETDEV_BACKEND")
-      (isModule "XEN_BLKDEV_BACKEND")
-      (isModule "XEN_PCIDEV_BACKEND")
-      (isYes "XEN_BALLOON")
-      (isYes "XEN_SCRUB_PAGES")
-    ];
-
     environment = {
       systemPackages = [
         cfg.package
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 5fce3ba54812..56cc9124338c 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -80,11 +80,6 @@ let
       poweroff -f
     '';
 
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "SERIAL_8250_CONSOLE")
-      (isYes "SERIAL_8250")
-    ];
-
     networking.usePredictableInterfaceNames = false;
   };
 
