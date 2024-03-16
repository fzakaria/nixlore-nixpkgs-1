From: "heyzec" <61238538+heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: add partlabel option
Date: Sat, 16 Mar 2024 14:55:23 +0000
Message-ID: <296438.patch.c44f39d00496@nixpkgs.nixlore.dev>
In-Reply-To: <296438@nixpkgs.nixlore.dev>
References: <296438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296438/commits/c44f39d00496ced01bb44b0f8a860c64998241cd
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 11 ++++++++---
 nixos/modules/tasks/filesystems.nix   | 16 +++++++++++++++-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 90a74c0ac578..34a54642baac 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -318,14 +318,19 @@ let
     inherit (config.boot.initrd) checkJournalingFS verbose
       preLVMCommands preDeviceCommands postDeviceCommands postResumeCommands postMountCommands preFailCommands kernelModules;
 
-    resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}")
-                    (filter (sd: hasPrefix "/dev/" sd.device && !sd.randomEncryption.enable
+    resumeDevices = map (sd: if sd ? device then sd.device
+      else if fs.label != null then "/dev/disk/by-label/${fs.label}"
+      else "/dev/disk/by-partlabel/${fs.partlabel}"
+    ) (filter (sd: hasPrefix "/dev/" sd.device && !sd.randomEncryption.enable
                              # Don't include zram devices
                              && !(hasPrefix "/dev/zram" sd.device)
                             ) config.swapDevices);
 
     fsInfo =
-      let f = fs: [ fs.mountPoint (if fs.device != null then fs.device else "/dev/disk/by-label/${fs.label}") fs.fsType (builtins.concatStringsSep "," fs.options) ];
+      let f = fs: [ fs.mountPoint (if fs.device != null then fs.device
+        else if fs.label != null then "/dev/disk/by-label/${fs.label}"
+        else "/dev/disk/by-partlabel/${fs.partlabel}"
+      ) fs.fsType (builtins.concatStringsSep "," fs.options) ];
       in pkgs.writeText "initrd-fsinfo" (concatStringsSep "\n" (concatMap f fileSystems));
 
     setHostId = optionalString (config.networking.hostId != null) ''
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 191b46271194..609c171a08d3 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -97,7 +97,20 @@ let
         default = null;
         example = "root-partition";
         type = types.nullOr nonEmptyStr;
-        description = lib.mdDoc "Label of the device (if any).";
+        description = lib.mdDoc ''
+          Filesystem label of the device (if any). This option will be
+          ignored if `device` is set.
+        '';
+      };
+
+      partlabel = mkOption {
+        default = null;
+        example = "root-partition";
+        type = types.nullOr nonEmptyStr;
+        description = lib.mdDoc ''
+          Partition label of the device (if any). This option will be
+          ignored if either `device` or `label` is set.
+        '';
       };
 
       autoFormat = mkOption {
@@ -190,6 +203,7 @@ let
     in fstabFileSystems: { }: concatMapStrings (fs:
       (if fs.device != null then escape fs.device
          else if fs.label != null then "/dev/disk/by-label/${escape fs.label}"
+         else if fs.partlabel != null then "/dev/disk/by-partlabel/${escape fs.partlabel}"
          else throw "No device specified for mount point ‘${fs.mountPoint}’.")
       + " " + escape fs.mountPoint
       + " " + fs.fsType
