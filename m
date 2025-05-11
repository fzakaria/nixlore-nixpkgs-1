From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrbk: fix sudo wheel group requirement
Date: Sun, 11 May 2025 02:10:06 +0000
Message-ID: <406038.patch.df2cb251e5a8@nixpkgs.nixlore.dev>
In-Reply-To: <406038@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038/commits/df2cb251e5a8e1f6588c8c655dd190dd7fa0819d
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/btrbk.nix | 83 +++++++++++++++----------
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/btrbk-sudo-wheel.nix        | 47 ++++++++++++++
 pkgs/by-name/bt/btrbk/package.nix       |  1 +
 4 files changed, 98 insertions(+), 34 deletions(-)
 create mode 100644 nixos/tests/btrbk-sudo-wheel.nix

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 4b705b3fb88b..17657775562e 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -63,45 +63,59 @@ let
     else
       concatLists (mapAttrsToList (genSection name) value);
 
-  sudoRule = {
-    users = [ "btrbk" ];
-    commands = [
-      {
-        command = "${pkgs.btrfs-progs}/bin/btrfs";
-        options = [ "NOPASSWD" ];
-      }
-      {
-        command = "${pkgs.coreutils}/bin/mkdir";
-        options = [ "NOPASSWD" ];
-      }
-      {
-        command = "${pkgs.coreutils}/bin/readlink";
-        options = [ "NOPASSWD" ];
-      }
-      # for ssh, they are not the same than the one hard coded in ${pkgs.btrbk}
-      {
-        command = "/run/current-system/sw/bin/btrfs";
-        options = [ "NOPASSWD" ];
-      }
-      {
-        command = "/run/current-system/sw/bin/mkdir";
-        options = [ "NOPASSWD" ];
-      }
-      {
-        command = "/run/current-system/sw/bin/readlink";
-        options = [ "NOPASSWD" ];
-      }
-    ];
-  };
+  sudoRules = [
+    {
+      users = [ "btrbk" ];
+      commands = [
+        { command = "!ALL"; }
+      ];
+    }
+    {
+      users = [ "btrbk" ];
+      commands = [
+        {
+          command = "${pkgs.btrfs-progs}/bin/btrfs";
+          options = [ "NOPASSWD" ];
+        }
+        {
+          command = "${pkgs.coreutils}/bin/mkdir";
+          options = [ "NOPASSWD" ];
+        }
+        {
+          command = "${pkgs.coreutils}/bin/readlink";
+          options = [ "NOPASSWD" ];
+        }
+        # for ssh, they are not the same than the one hard coded in ${pkgs.btrbk}
+        {
+          command = "/run/current-system/sw/bin/btrfs";
+          options = [ "NOPASSWD" ];
+        }
+        {
+          command = "/run/current-system/sw/bin/mkdir";
+          options = [ "NOPASSWD" ];
+        }
+        {
+          command = "/run/current-system/sw/bin/readlink";
+          options = [ "NOPASSWD" ];
+        }
+      ];
+    }
+  ];
+
+  cfgSec = config.security;
 
   sudo_doas =
-    if config.security.sudo.enable || config.security.sudo-rs.enable then
+    if cfgSec.sudo.enable || cfgSec.sudo-rs.enable then
       "sudo"
-    else if config.security.doas.enable then
+    else if cfgSec.doas.enable then
       "doas"
     else
       throw "The btrbk nixos module needs either sudo or doas enabled in the configuration";
 
+  sudo_exec_wheel = cfgSec.sudo.execWheelOnly || cfgSec.sudo-rs.execWheelOnly;
+
+  sudoWheel = optional (sudo_doas == "sudo" && sudo_exec_wheel) "wheel";
+
   addDefaults = settings: { backend = "btrfs-progs-${sudo_doas}"; } // settings;
 
   mkConfigFile =
@@ -287,8 +301,8 @@ in
 
     environment.systemPackages = [ pkgs.btrbk ] ++ cfg.extraPackages;
 
-    security.sudo.extraRules = mkIf (sudo_doas == "sudo") [ sudoRule ];
-    security.sudo-rs.extraRules = mkIf (sudo_doas == "sudo") [ sudoRule ];
+    security.sudo.extraRules = mkIf (sudo_doas == "sudo") sudoRules;
+    security.sudo-rs.extraRules = mkIf (sudo_doas == "sudo") sudoRules;
 
     security.doas = mkIf (sudo_doas == "doas") {
       extraRules =
@@ -321,6 +335,7 @@ in
       createHome = true;
       shell = "${pkgs.bash}/bin/bash";
       group = "btrbk";
+      extraGroups = sudoWheel;
       openssh.authorizedKeys.keys = map (
         v:
         let
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index badad067fe11..8564393a1a4e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -306,6 +306,7 @@ in
   btrbk-doas = runTest ./btrbk-doas.nix;
   btrbk-no-timer = runTest ./btrbk-no-timer.nix;
   btrbk-section-order = runTest ./btrbk-section-order.nix;
+  btrbk-sudo-wheel = runTest ./btrbk-sudo-wheel.nix;
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
diff --git a/nixos/tests/btrbk-sudo-wheel.nix b/nixos/tests/btrbk-sudo-wheel.nix
new file mode 100644
index 000000000000..5cfa927a80cb
--- /dev/null
+++ b/nixos/tests/btrbk-sudo-wheel.nix
@@ -0,0 +1,47 @@
+{ pkgs, ... }:
+{
+  name = "btrbk-sudo-wheel";
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      security.sudo = {
+        execWheelOnly = true;
+        wheelNeedsPassword = false;
+      };
+      environment.systemPackages = with pkgs; [ btrfs-progs ];
+      services.btrbk.instances.local = {
+        onCalendar = null;
+        settings.volume."/mnt" = {
+          snapshot_dir = "btrbk/local";
+          subvolume = "to_backup";
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    # Create btrfs partition at /mnt
+    machine.succeed("truncate --size=128M /data_fs")
+    machine.succeed("mkfs.btrfs /data_fs")
+    machine.succeed("mkdir /mnt")
+    machine.succeed("mount /data_fs /mnt")
+    machine.succeed("btrfs subvolume create /mnt/to_backup")
+    machine.succeed("mkdir -p /mnt/btrbk/local")
+
+    # Manually starting the service should still work.
+    machine.succeed("echo foo > /mnt/to_backup/bar")
+    machine.start_job("btrbk-local.service")
+
+    machine.fail("journalctl -b -o cat -u btrbk-local.service -g 'sudo: Permission denied'");
+
+    machine.wait_until_succeeds("cat /mnt/btrbk/local/*/bar | grep foo")
+
+    machine.fail("sudo -u btrbk cat /etc/shadow")
+    machine.fail("sudo -u btrbk cat /etc/sudoers")
+  '';
+}
diff --git a/pkgs/by-name/bt/btrbk/package.nix b/pkgs/by-name/bt/btrbk/package.nix
index 9673585883d4..a98df75496e6 100644
--- a/pkgs/by-name/bt/btrbk/package.nix
+++ b/pkgs/by-name/bt/btrbk/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     inherit (nixosTests)
       btrbk
+      btrbk-sudo-wheel
       btrbk-no-timer
       btrbk-section-order
       btrbk-doas
