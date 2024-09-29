From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bcachefs-unlock: init
Date: Sun, 29 Sep 2024 00:39:43 +0000
Message-ID: <345207.patch.84073deecfd1@nixpkgs.nixlore.dev>
In-Reply-To: <345207@nixpkgs.nixlore.dev>
References: <345207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345207/commits/84073deecfd1c5ed64424ca47c878a0f8079f1a2
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../tasks/filesystems/bcachefs-unlock.nix     | 41 ++++++++++++++++
 nixos/modules/tasks/filesystems/bcachefs.nix  | 47 +------------------
 3 files changed, 43 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/tasks/filesystems/bcachefs-unlock.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6408c97d222f..676dfbd90a82 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1746,6 +1746,7 @@
   ./tasks/filesystems.nix
   ./tasks/filesystems/apfs.nix
   ./tasks/filesystems/bcachefs.nix
+  ./tasks/filesystems/bcachefs-unlock.nix
   ./tasks/filesystems/btrfs.nix
   ./tasks/filesystems/cifs.nix
   ./tasks/filesystems/ecryptfs.nix
diff --git a/nixos/modules/tasks/filesystems/bcachefs-unlock.nix b/nixos/modules/tasks/filesystems/bcachefs-unlock.nix
new file mode 100644
index 000000000000..97d8afe3f429
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/bcachefs-unlock.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+{
+  options.bcachefs-unlock.enable =
+    lib.mkEnableOption "unlocking bcachefs file systems with a systemd generator."
+    // {
+      default =
+        (config.boot.supportedFilesystems.bcachefs or false)
+        || (config.boot.initrd.supportedFilesystems.bcachefs or false);
+      defaultText = "boot.supportedFilesystems.bcachefs || boot.initrd.supportedFilesystems.bcachefs";
+    };
+
+  config = lib.mkIf config.bcachefs-unlock.enable {
+    boot.initrd.systemd.contents."/etc/systemd/system-generators/bcachefs-fstab-generator".source =
+      "${pkgs.bcachefs-fstab-generator}/bin/bcachefs-fstab-generator";
+
+    boot.initrd.systemd.services."bcachefs-unlock@" = {
+      overrideStrategy = "asDropin";
+      path = [
+        pkgs.bcachefs-tools
+        config.boot.initrd.systemd.package
+      ];
+      serviceConfig.ExecSearchPath = lib.makeBinPath [ pkgs.bcachefs-tools ];
+    };
+
+    systemd.generators.bcachefs-fstab-generator = "${pkgs.bcachefs-fstab-generator}/bin/bcachefs-fstab-generator";
+
+    systemd.services."bcachefs-unlock@" = {
+      overrideStrategy = "asDropin";
+      path = [
+        pkgs.bcachefs-tools
+        config.systemd.package
+      ];
+      serviceConfig.ExecSearchPath = lib.makeBinPath [ pkgs.bcachefs-tools ];
+    };
+  };
+}
diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d7e83464391c..61d12c61a7af 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -71,46 +71,6 @@ let
     tryUnlock ${name} ${firstDevice fs}
   '';
 
-  mkUnits = prefix: name: fs: let
-    mountUnit = "${utils.escapeSystemdPath (prefix + (lib.removeSuffix "/" fs.mountPoint))}.mount";
-    device = firstDevice fs;
-    deviceUnit = "${utils.escapeSystemdPath device}.device";
-  in {
-    name = "unlock-bcachefs-${utils.escapeSystemdPath fs.mountPoint}";
-    value = {
-      description = "Unlock bcachefs for ${fs.mountPoint}";
-      requiredBy = [ mountUnit ];
-      after = [ deviceUnit ];
-      before = [ mountUnit "shutdown.target" ];
-      bindsTo = [ deviceUnit ];
-      conflicts = [ "shutdown.target" ];
-      unitConfig.DefaultDependencies = false;
-      serviceConfig = {
-        Type = "oneshot";
-        ExecCondition = "${pkgs.bcachefs-tools}/bin/bcachefs unlock -c \"${device}\"";
-        Restart = "on-failure";
-        RestartMode = "direct";
-        # Ideally, this service would lock the key on stop.
-        # As is, RemainAfterExit doesn't accomplish anything.
-        RemainAfterExit = true;
-      };
-      script = let
-        unlock = ''${pkgs.bcachefs-tools}/bin/bcachefs unlock "${device}"'';
-        unlockInteractively = ''${config.boot.initrd.systemd.package}/bin/systemd-ask-password --timeout=0 "enter passphrase for ${name}" | exec ${unlock}'';
-      in if useClevis fs then ''
-        if ${config.boot.initrd.clevis.package}/bin/clevis decrypt < "/etc/clevis/${device}.jwe" | ${unlock}
-        then
-          printf "unlocked ${name} using clevis\n"
-        else
-          printf "falling back to interactive unlocking...\n"
-          ${unlockInteractively}
-        fi
-      '' else ''
-        ${unlockInteractively}
-      '';
-    };
-  };
-
   assertions = [
     {
       assertion = let
@@ -140,10 +100,7 @@ in
       boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
       services.udev.packages = [ pkgs.bcachefs-tools ];
 
-      systemd = {
-        packages = [ pkgs.bcachefs-tools ];
-        services = lib.mapAttrs' (mkUnits "") (lib.filterAttrs (n: fs: (fs.fsType == "bcachefs") && (!utils.fsNeededForBoot fs)) config.fileSystems);
-      };
+      systemd.packages = [ pkgs.bcachefs-tools ];
     }
 
     (lib.mkIf ((config.boot.initrd.supportedFilesystems.bcachefs or false) || (bootFs != {})) {
@@ -164,8 +121,6 @@ in
       '';
 
       boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (commonFunctions + lib.concatStrings (lib.mapAttrsToList openCommand bootFs));
-
-      boot.initrd.systemd.services = lib.mapAttrs' (mkUnits "/sysroot") bootFs;
     })
   ]);
 }
