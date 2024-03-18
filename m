From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stage-1-init: Use EFI for hibernation resume.
Date: Mon, 18 Mar 2024 10:41:33 +0000
Message-ID: <296876.patch.8a1b35151e5a@nixpkgs.nixlore.dev>
In-Reply-To: <296876@nixpkgs.nixlore.dev>
References: <296876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296876/commits/8a1b35151e5af9ddb36b41ba6ebed2301ef7bc63
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd won't allow you to hibernate without EFI anyway, unless you
use 'resume=', so this doesn't affect the functionality for anyone.
---
 nixos/modules/system/boot/stage-1-init.sh    | 34 +++++++-----------
 nixos/modules/system/boot/stage-1.nix        | 36 +++++++++++++++-----
 nixos/modules/system/boot/systemd.nix        |  6 +++-
 nixos/modules/system/boot/systemd/initrd.nix |  5 ++-
 4 files changed, 47 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 59cf1a47fb7f..f7169113dcb2 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -227,6 +227,10 @@ for o in $(cat /proc/cmdline); do
         boot.panic_on_fail|stage1panic=1)
             panicOnFail=1
             ;;
+	resume=*)
+	    set -- $(IFS==; echo $o)
+	    resumeDevice=$2
+	    ;;
         root=*)
             # If a root device is specified on the kernel command
             # line, make it available through the symlink /dev/root.
@@ -475,29 +479,15 @@ lustrateRoot () {
 
 
 if test -e /sys/power/resume -a -e /sys/power/disk; then
-    if test -n "@resumeDevice@" && waitDevice "@resumeDevice@"; then
-        resumeDev="@resumeDevice@"
-        resumeInfo="$(udevadm info -q property "$resumeDev" )"
-    else
-        for sd in @resumeDevices@; do
-            # Try to detect resume device. According to Ubuntu bug:
-            # https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bug/923326/comments/1
-            # when there are multiple swap devices, we can't know where the hibernate
-            # image will reside. We can check all of them for swsuspend blkid.
-            if waitDevice "$sd"; then
-                resumeInfo="$(udevadm info -q property "$sd")"
-                if [ "$(echo "$resumeInfo" | sed -n 's/^ID_FS_TYPE=//p')" = "swsuspend" ]; then
-                    resumeDev="$sd"
-                    break
-                fi
-            fi
-        done
-    fi
-    if test -n "$resumeDev"; then
-        resumeMajor="$(echo "$resumeInfo" | sed -n 's/^MAJOR=//p')"
-        resumeMinor="$(echo "$resumeInfo" | sed -n 's/^MINOR=//p')"
-        echo "$resumeMajor:$resumeMinor" > /sys/power/resume 2> /dev/null || echo "failed to resume..."
+    if test -n "$resumeDevice"; then
+        waitDevice "$resumeDevice"
+    elif modprobe efivarfs && mount -t efivarfs efivarfs /sys/firmware/efi/efivars && test -e /sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67; then
+	export GCONV_PATH=@extraUtils@/lib/gconv
+        UUID=$(dd status=none bs=1 skip=4 < /sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67 | iconv -f UTF-16 -t UTF-8 | jq -r .uuid) \
+	    && waitDevice "/dev/disk/by-uuid/$UUID"
     fi
+
+    systemd-hibernate-resume
 fi
 
 @postResumeCommands@
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 6462e4fd51fc..eb01f1d96218 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -146,6 +146,13 @@ let
       copy_bin_and_libs ${pkgs.kmod}/bin/kmod
       ln -sf kmod $out/bin/modprobe
 
+      # Hibernation
+      copy_bin_and_libs ${lib.getBin pkgs.stdenv.cc.libc}/bin/iconv
+      mkdir -p $out/lib/gconv
+      cp ${pkgs.stdenv.cc.libc.out}/lib/gconv/UTF-16.so $out/lib/gconv
+      copy_bin_and_libs ${pkgs.jq}/bin/jq
+      copy_bin_and_libs ${config.systemd.package}/lib/systemd/systemd-hibernate-resume
+
       # Copy multipath.
       ${optionalString config.services.multipath.enable ''
         copy_bin_and_libs ${config.services.multipath.package}/bin/multipath
@@ -206,6 +213,21 @@ let
         echo "patching $i..."
         patchelf --set-rpath $out/lib $i
       done
+      cp ${pkgs.writeText "gconv-modules" ''
+        alias   UTF16//                 UTF-16//
+        module  UTF-16//                INTERNAL                UTF-16          1
+        module  INTERNAL                UTF-16//                UTF-16          1
+
+        #       from                    to                      module          cost
+        alias   UTF16LE//               UTF-16LE//
+        module  UTF-16LE//              INTERNAL                UTF-16          1
+        module  INTERNAL                UTF-16LE//              UTF-16          1
+
+        #       from                    to                      module          cost
+        alias   UTF16BE//               UTF-16BE//
+        module  UTF-16BE//              INTERNAL                UTF-16          1
+        module  INTERNAL                UTF-16BE//              UTF-16          1
+      ''} $out/lib/gconv/gconv-modules
 
       if [ -z "${toString (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform)}" ]; then
       # Make sure that the patchelf'ed binaries still work.
@@ -309,8 +331,6 @@ let
 
     inherit linkUnits udevRules extraUtils;
 
-    inherit (config.boot) resumeDevice;
-
     inherit (config.system.nixos) distroName;
 
     inherit (config.system.build) earlyMountScript;
@@ -318,12 +338,6 @@ let
     inherit (config.boot.initrd) checkJournalingFS verbose
       preLVMCommands preDeviceCommands postDeviceCommands postResumeCommands postMountCommands preFailCommands kernelModules;
 
-    resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}")
-                    (filter (sd: hasPrefix "/dev/" sd.device && !sd.randomEncryption.enable
-                             # Don't include zram devices
-                             && !(hasPrefix "/dev/zram" sd.device)
-                            ) config.swapDevices);
-
     fsInfo =
       let f = fs: [ fs.mountPoint (if fs.device != null then fs.device else "/dev/disk/by-label/${fs.label}") fs.fsType (builtins.concatStringsSep "," fs.options) ];
       in pkgs.writeText "initrd-fsinfo" (concatStringsSep "\n" (concatMap f fileSystems));
@@ -352,6 +366,12 @@ let
         { object = "${modulesClosure}/lib";
           symlink = "/lib";
         }
+        { object = "${config.boot.initrd.osRelease}";
+          symlink = "/etc/os-release";
+        }
+        { object = "${config.boot.initrd.osRelease}";
+          symlink = "/etc/initrd-release";
+        }
         { object = pkgs.runCommand "initrd-kmod-blacklist-ubuntu" {
               src = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
               preferLocalBuild = true;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a8885aee78f2..fb7b5b062957 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -673,7 +673,11 @@ in
     # https://github.com/systemd/systemd/pull/12226
     boot.kernel.sysctl."kernel.pid_max" = mkIf pkgs.stdenv.is64bit (lib.mkDefault 4194304);
 
-    boot.kernelParams = optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";
+    boot.kernelParams = lib.mkMerge [
+      (lib.mkIf (!cfg.enableUnifiedCgroupHierarchy) [ "systemd.unified_cgroup_hierarchy=0" ])
+      (lib.mkIf (config.boot.resumeDevice != "") [ "resume=${config.boot.resumeDevice}" ])
+    ];
+    boot.initrd.availableKernelModules = lib.optional cfg.package.withEfi "efivarfs";
 
     # Avoid potentially degraded system state due to
     # "Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2)."
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 7abba80fbefb..a64784d091c1 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -389,12 +389,11 @@ in {
       "autofs"
       # systemd-cryptenroll
     ] ++ lib.optional cfg.enableTpm2 "tpm-tis"
-    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb"
-    ++ lib.optional cfg.package.withEfi "efivarfs";
+    ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb";
 
     boot.kernelParams = [
       "root=${config.boot.initrd.systemd.root}"
-    ] ++ lib.optional (config.boot.resumeDevice != "") "resume=${config.boot.resumeDevice}";
+    ];
 
     boot.initrd.systemd = {
       initrdBin = [pkgs.bash pkgs.coreutils cfg.package.kmod cfg.package];
