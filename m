From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 12:59:11 +0000
Message-ID: <334379.patch.f6cf2f0247c1@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379/commits/f6cf2f0247c10617bf6f0ffb35b870eeb24083a8
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2009.section.md   |  4 +-
 .../activation/etc-overlay-immutable.nix      |  4 +-
 .../tests/activation/etc-overlay-mutable.nix  |  4 +-
 nixos/tests/caddy.nix                         | 12 +++---
 nixos/tests/initrd-luks-empty-passphrase.nix  |  8 ++--
 nixos/tests/nixos-rebuild-specialisations.nix |  3 +-
 nixos/tests/switch-test.nix                   | 38 +++++++++----------
 nixos/tests/systemd-initrd-btrfs-raid.nix     |  4 +-
 nixos/tests/systemd-initrd-luks-fido2.nix     |  4 +-
 nixos/tests/systemd-initrd-luks-keyfile.nix   |  4 +-
 nixos/tests/systemd-initrd-luks-password.nix  |  4 +-
 nixos/tests/systemd-initrd-swraid.nix         | 16 ++++----
 nixos/tests/systemd-sysusers-immutable.nix    |  4 +-
 nixos/tests/systemd-sysusers-mutable.nix      |  4 +-
 nixos/tests/taskserver.nix                    |  4 +-
 nixos/tests/thanos.nix                        |  2 +-
 16 files changed, 61 insertions(+), 58 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.section.md b/nixos/doc/manual/release-notes/rl-2009.section.md
index 900c20dbe717..f3a16f2fb611 100644
--- a/nixos/doc/manual/release-notes/rl-2009.section.md
+++ b/nixos/doc/manual/release-notes/rl-2009.section.md
@@ -377,7 +377,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
   ```nix
   {
-    specialisation.example-sub-configuration = {
+    specialisation.example_sub_configuration = {
       configuration = {
         # ...
       };
@@ -389,7 +389,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
   ```nix
   {
-    specialisation.example-sub-configuration = {
+    specialisation.example_sub_configuration = {
       inheritParentConfig = false;
       configuration = {
         # ...
diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
index 6d56db43f0b2..0dd0d8cb4164 100644
--- a/nixos/tests/activation/etc-overlay-immutable.nix
+++ b/nixos/tests/activation/etc-overlay-immutable.nix
@@ -20,7 +20,7 @@
       "filemount".text = "keep";
     };
 
-    specialisation.new-generation.configuration = {
+    specialisation.new_generation.configuration = {
       environment.etc."newgen".text = "newgen";
     };
   };
@@ -57,7 +57,7 @@
       machine.succeed("touch /etc/mountpoint/extra-file")
       machine.succeed("mount --bind /dev/null /etc/filemount")
 
-      machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+      machine.succeed("/run/current-system/specialisation/new_generation/bin/switch-to-configuration switch")
 
       assert machine.succeed("cat /etc/newgen") == "newgen"
 
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index 8561ff7fd230..bdbdd7724038 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -12,7 +12,7 @@
     boot.initrd.systemd.enable = true;
     boot.kernelPackages = pkgs.linuxPackages_latest;
 
-    specialisation.new-generation.configuration = {
+    specialisation.new_generation.configuration = {
       environment.etc."newgen".text = "newgen";
     };
   };
@@ -37,7 +37,7 @@
       machine.succeed("touch /etc/filemount")
       machine.succeed("mount --bind /dev/null /etc/filemount")
 
-      machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+      machine.succeed("/run/current-system/specialisation/new_generation/bin/switch-to-configuration switch")
 
       assert machine.succeed("cat /etc/newgen") == "newgen"
       assert machine.succeed("cat /etc/mutable") == "mutable"
diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 0efe8f94e39d..1de39d71d4b2 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -22,13 +22,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       '';
       services.caddy.enableReload = true;
 
-      specialisation.config-reload.configuration = {
+      specialisation.config_reload.configuration = {
         services.caddy.extraConfig = ''
           http://localhost:8080 {
           }
         '';
       };
-      specialisation.multiple-configs.configuration = {
+      specialisation.multiple_configs.configuration = {
         services.caddy.virtualHosts = {
           "http://localhost:8080" = { };
           "http://localhost:8081" = { };
@@ -48,7 +48,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           };
         };
       };
-      specialisation.explicit-config-file.configuration = {
+      specialisation.explicit_config_file.configuration = {
         services.caddy.configFile = pkgs.writeText "Caddyfile" ''
         localhost:80
 
@@ -60,9 +60,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
   testScript = { nodes, ... }:
     let
-      explicitConfigFile = "${nodes.webserver.system.build.toplevel}/specialisation/explicit-config-file";
-      justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/config-reload";
-      multipleConfigs = "${nodes.webserver.system.build.toplevel}/specialisation/multiple-configs";
+      explicitConfigFile = "${nodes.webserver.system.build.toplevel}/specialisation/explicit_config_file";
+      justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/config_reload";
+      multipleConfigs = "${nodes.webserver.system.build.toplevel}/specialisation/multiple_configs";
       rfc42Config = "${nodes.webserver.system.build.toplevel}/specialisation/rfc42";
     in
     ''
diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
index a846c120415d..3e382d6d5e22 100644
--- a/nixos/tests/initrd-luks-empty-passphrase.nix
+++ b/nixos/tests/initrd-luks-empty-passphrase.nix
@@ -35,7 +35,7 @@ in {
     };
     environment.systemPackages = with pkgs; [ cryptsetup ];
 
-    specialisation.boot-luks-wrong-keyfile.configuration = {
+    specialisation.boot_luks_wrong_keyfile.configuration = {
       boot.initrd.luks.devices = lib.mkVMOverride {
         cryptroot = {
           device = "/dev/vdb";
@@ -48,7 +48,7 @@ in {
       boot.initrd.secrets."/etc/cryptroot.key" = keyfile;
     };
 
-    specialisation.boot-luks-missing-keyfile.configuration = {
+    specialisation.boot_luks_missing_keyfile.configuration = {
       boot.initrd.luks.devices = lib.mkVMOverride {
         cryptroot = {
           device = "/dev/vdb";
@@ -85,7 +85,7 @@ in {
     # Create encrypted volume
     machine.wait_for_unit("multi-user.target")
     machine.succeed("echo "" | cryptsetup luksFormat /dev/vdb --batch-mode")
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks-wrong-keyfile.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_luks_wrong_keyfile.conf")
     machine.succeed("sync")
     machine.crash()
 
@@ -94,7 +94,7 @@ in {
     assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
 
     # Choose boot-luks-missing-keyfile specialisation
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks-missing-keyfile.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_luks_missing_keyfile.conf")
     machine.succeed("sync")
     machine.crash()
 
diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
index a5b916f7d7e9..08314b30543c 100644
--- a/nixos/tests/nixos-rebuild-specialisations.nix
+++ b/nixos/tests/nixos-rebuild-specialisations.nix
@@ -147,7 +147,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           "${wrongConfigFile}",
           "/etc/nixos/configuration.nix",
       )
+      # TODO: turn this into a failure when we turn the warning into an error
       with subtest("Make sure that invalid specialisation names are rejected"):
-          machine.fail("nixos-rebuild switch")
+          machine.succeed("nixos-rebuild switch")
     '';
 })
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index d90e5bb088ce..b73f57750a12 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -337,7 +337,7 @@ in {
           systemd.services."instantiated@".serviceConfig.X-Test = "test";
         };
 
-        restart-and-reload-by-activation-script.configuration = {
+        restart_and_reload_by_activation_script.configuration = {
           systemd.services = rec {
             simple-service = {
               # No wantedBy so we can check if the activation script restart triggers them
@@ -430,8 +430,8 @@ in {
           };
         };
 
-        restart-and-reload-by-activation-script-modified.configuration = {
-          imports = [ restart-and-reload-by-activation-script.configuration ];
+        restart_and_reload_by_activation_script_modified.configuration = {
+          imports = [ restart_and_reload_by_activation_script.configuration ];
           systemd.services.reload-triggers-and-restart.serviceConfig.X-Modified = "test";
           systemd.services."templated-reload-triggers-and-restart@instance" = {
             overrideStrategy = "asDropin";
@@ -439,7 +439,7 @@ in {
           };
         };
 
-        simple-socket.configuration = {
+        simple_socket.configuration = {
           systemd.services.socket-activated = {
             description = "A socket-activated service";
             stopIfChanged = lib.mkDefault false;
@@ -455,18 +455,18 @@ in {
           };
         };
 
-        simple-socket-service-modified.configuration = {
-          imports = [ simple-socket.configuration ];
+        simple_socket_service_modified.configuration = {
+          imports = [ simple_socket.configuration ];
           systemd.services.socket-activated.serviceConfig.X-Test = "test";
         };
 
-        simple-socket-stop-if-changed.configuration = {
-          imports = [ simple-socket.configuration ];
+        simple_socket_stop_if_changed.configuration = {
+          imports = [ simple_socket.configuration ];
           systemd.services.socket-activated.stopIfChanged = true;
         };
 
-        simple-socket-stop-if-changed-and-reloadtrigger.configuration = {
-          imports = [ simple-socket.configuration ];
+        simple_socket_stop_if_changed_and_reloadtrigger.configuration = {
+          imports = [ simple_socket.configuration ];
           systemd.services.socket-activated = {
             stopIfChanged = true;
             reloadTriggers = [ "test" ];
@@ -1105,7 +1105,7 @@ in {
 
     with subtest("restart and reload by activation script"):
         switch_to_specialisation("${machine}", "simpleServiceNorestart")
-        out = switch_to_specialisation("${machine}", "restart-and-reload-by-activation-script")
+        out = switch_to_specialisation("${machine}", "restart_and_reload_by_activation_script")
         assert_contains(out, "stopping the following units: test.service\n")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
@@ -1147,7 +1147,7 @@ in {
         ]}\n")
         # Switch to the same system where the example services get restarted
         # and reloaded by the activation script
-        out = switch_to_specialisation("${machine}", "restart-and-reload-by-activation-script")
+        out = switch_to_specialisation("${machine}", "restart_and_reload_by_activation_script")
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_contains(out, "reloading the following units: ${sortedUnits [
@@ -1170,7 +1170,7 @@ in {
         assert_lacks(out, "the following new units were started:")
         # Switch to the same system and see if the service gets restarted when it's modified
         # while the fact that it's supposed to be reloaded by the activation script is ignored.
-        out = switch_to_specialisation("${machine}", "restart-and-reload-by-activation-script-modified")
+        out = switch_to_specialisation("${machine}", "restart_and_reload_by_activation_script_modified")
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_contains(out, "reloading the following units: ${sortedUnits [
@@ -1192,7 +1192,7 @@ in {
         assert_lacks(out, "\nstarting the following units:")
         assert_lacks(out, "the following new units were started:")
         # The same, but in dry mode
-        out = switch_to_specialisation("${machine}", "restart-and-reload-by-activation-script", action="dry-activate")
+        out = switch_to_specialisation("${machine}", "restart_and_reload_by_activation_script", action="dry-activate")
         assert_lacks(out, "would stop the following units:")
         assert_lacks(out, "would NOT stop the following changed units:")
         assert_contains(out, "would reload the following units: ${sortedUnits [
@@ -1216,7 +1216,7 @@ in {
     with subtest("socket-activated services"):
         # Socket-activated services don't get started, just the socket
         machine.fail("[ -S /run/test.sock ]")
-        out = switch_to_specialisation("${machine}", "simple-socket")
+        out = switch_to_specialisation("${machine}", "simple_socket")
         # assert_lacks(out, "stopping the following units:") not relevant
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
@@ -1226,7 +1226,7 @@ in {
         machine.succeed("[ -S /run/test.sock ]")
 
         # Changing a non-activated service does nothing
-        out = switch_to_specialisation("${machine}", "simple-socket-service-modified")
+        out = switch_to_specialisation("${machine}", "simple_socket_service_modified")
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
@@ -1239,7 +1239,7 @@ in {
             raise Exception("Socket was not properly activated")  # idk how that would happen tbh
 
         # Changing an activated service with stopIfChanged=false restarts the service
-        out = switch_to_specialisation("${machine}", "simple-socket")
+        out = switch_to_specialisation("${machine}", "simple_socket")
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
@@ -1253,7 +1253,7 @@ in {
 
         # Changing an activated service with stopIfChanged=true stops the service and
         # socket and starts the socket
-        out = switch_to_specialisation("${machine}", "simple-socket-stop-if-changed")
+        out = switch_to_specialisation("${machine}", "simple_socket_stop_if_changed")
         assert_contains(out, "stopping the following units: socket-activated.service, socket-activated.socket\n")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
@@ -1266,7 +1266,7 @@ in {
             raise Exception("Socket was not properly activated after the service was restarted")
 
         # Changing a reload trigger of a socket-activated unit only reloads it
-        out = switch_to_specialisation("${machine}", "simple-socket-stop-if-changed-and-reloadtrigger")
+        out = switch_to_specialisation("${machine}", "simple_socket_stop_if_changed_and_reloadtrigger")
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_contains(out, "reloading the following units: socket-activated.service\n")
diff --git a/nixos/tests/systemd-initrd-btrfs-raid.nix b/nixos/tests/systemd-initrd-btrfs-raid.nix
index 9196033789cb..d2b427ab177b 100644
--- a/nixos/tests/systemd-initrd-btrfs-raid.nix
+++ b/nixos/tests/systemd-initrd-btrfs-raid.nix
@@ -19,7 +19,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
       emergencyAccess = true;
     };
 
-    specialisation.boot-btrfs-raid.configuration = {
+    specialisation.boot_btrfs_raid.configuration = {
       fileSystems = lib.mkVMOverride {
         "/".fsType = lib.mkForce "btrfs";
       };
@@ -33,7 +33,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     machine.succeed("mkdir -p /mnt && mount /dev/vdb /mnt && echo hello > /mnt/test && umount /mnt")
 
     # Boot from the RAID
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-btrfs-raid.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_btrfs_raid.conf")
     machine.succeed("sync")
     machine.crash()
     machine.wait_for_unit("multi-user.target")
diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
index 207f51f4dd9b..b12f98599f95 100644
--- a/nixos/tests/systemd-initrd-luks-fido2.nix
+++ b/nixos/tests/systemd-initrd-luks-fido2.nix
@@ -17,7 +17,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
 
     environment.systemPackages = with pkgs; [ cryptsetup ];
 
-    specialisation.boot-luks.configuration = {
+    specialisation.boot_luks.configuration = {
       boot.initrd.luks.devices = lib.mkVMOverride {
         cryptroot = {
           device = "/dev/vdb";
@@ -36,7 +36,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     machine.succeed("PASSWORD=supersecret SYSTEMD_LOG_LEVEL=debug systemd-cryptenroll --fido2-device=auto /dev/vdb |& systemd-cat")
 
     # Boot from the encrypted disk
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_luks.conf")
     machine.succeed("sync")
     machine.crash()
 
diff --git a/nixos/tests/systemd-initrd-luks-keyfile.nix b/nixos/tests/systemd-initrd-luks-keyfile.nix
index 617c003484b9..10ce669b964a 100644
--- a/nixos/tests/systemd-initrd-luks-keyfile.nix
+++ b/nixos/tests/systemd-initrd-luks-keyfile.nix
@@ -26,7 +26,7 @@ in {
       emergencyAccess = true;
     };
 
-    specialisation.boot-luks.configuration = {
+    specialisation.boot_luks.configuration = {
       boot.initrd.luks.devices = lib.mkVMOverride {
         cryptroot = {
           device = "/dev/vdb";
@@ -45,7 +45,7 @@ in {
     machine.succeed("cryptsetup luksFormat -q --iter-time=1 -d ${keyfile} /dev/vdb")
 
     # Boot from the encrypted disk
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_luks.conf")
     machine.succeed("sync")
     machine.crash()
 
diff --git a/nixos/tests/systemd-initrd-luks-password.nix b/nixos/tests/systemd-initrd-luks-password.nix
index 66b5022d87fd..7f8fec06e6a5 100644
--- a/nixos/tests/systemd-initrd-luks-password.nix
+++ b/nixos/tests/systemd-initrd-luks-password.nix
@@ -18,7 +18,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
       emergencyAccess = true;
     };
 
-    specialisation.boot-luks.configuration = {
+    specialisation.boot_luks.configuration = {
       boot.initrd.luks.devices = lib.mkVMOverride {
         # We have two disks and only type one password - key reuse is in place
         cryptroot.device = "/dev/vdb";
@@ -40,7 +40,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     machine.succeed("mkfs.ext4 /dev/mapper/cryptroot2")
 
     # Boot from the encrypted disk
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_luks.conf")
     machine.succeed("sync")
     machine.crash()
 
diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index d00e67b5705a..18bb4da781c4 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -31,10 +31,10 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
       kernelModules = [ "raid0" ];
     };
 
-    specialisation.boot-swraid.configuration.virtualisation.rootDevice = "/dev/disk/by-label/testraid";
+    specialisation.boot_swraid.configuration.virtualisation.rootDevice = "/dev/disk/by-label/testraid";
     # This protects against a regression. We do not have to switch to it.
     # It's sufficient to trigger its evaluation.
-    specialisation.build-old-initrd.configuration.boot.initrd.systemd.enable = lib.mkForce false;
+    specialisation.build_old_initrd.configuration.boot.initrd.systemd.enable = lib.mkForce false;
   };
 
   testScript = ''
@@ -44,16 +44,18 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     machine.succeed("mkdir -p /mnt && mount /dev/md0 /mnt && echo hello > /mnt/test && umount /mnt")
 
     # Boot from the RAID
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-swraid.conf")
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot_swraid.conf")
     machine.succeed("sync")
     machine.crash()
     machine.wait_for_unit("multi-user.target")
 
     # Ensure we have successfully booted from the RAID
-    assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
-    assert "/dev/md0 on / type ext4" in machine.succeed("mount")
-    assert "hello" in machine.succeed("cat /test")
-    assert "md0" in machine.succeed("cat /proc/mdstat")
+    assert "(initrd)" in machine.succeed("systemd-analyze"), "not booted with systemd in stage 1"
+    mounts = machine.succeed("mount")
+    print(mounts)
+    assert "/dev/md0 on / type ext4" in mounts, "/dev/md0 not mounted on /"
+    assert "hello" in machine.succeed("cat /test"), "unexpected content in /test"
+    assert "md0" in machine.succeed("cat /proc/mdstat"), "md0 not in /proc/mdstat"
 
     expected_config = """MAILADDR test@example.com
 
diff --git a/nixos/tests/systemd-sysusers-immutable.nix b/nixos/tests/systemd-sysusers-immutable.nix
index 4d65b52a0d33..c876115b3fc1 100644
--- a/nixos/tests/systemd-sysusers-immutable.nix
+++ b/nixos/tests/systemd-sysusers-immutable.nix
@@ -29,7 +29,7 @@ in
       initialHashedPassword = sysuserPassword;
     };
 
-    specialisation.new-generation.configuration = {
+    specialisation.new_generation.configuration = {
       users.users.new-sysuser = {
         isSystemUser = true;
         group = "wheel";
@@ -53,7 +53,7 @@ in
       machine.fail("useradd manual-sysuser")
 
 
-    machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+    machine.succeed("/run/current-system/specialisation/new_generation/bin/switch-to-configuration switch")
 
 
     with subtest("new-sysuser user is created after switching to new generation"):
diff --git a/nixos/tests/systemd-sysusers-mutable.nix b/nixos/tests/systemd-sysusers-mutable.nix
index 9871a91cca97..7e53577a9277 100644
--- a/nixos/tests/systemd-sysusers-mutable.nix
+++ b/nixos/tests/systemd-sysusers-mutable.nix
@@ -31,7 +31,7 @@ in
       initialPassword = sysuserPassword;
     };
 
-    specialisation.new-generation.configuration = {
+    specialisation.new_generation.configuration = {
       users.users.new-sysuser = {
         isSystemUser = true;
         group = "wheel";
@@ -67,7 +67,7 @@ in
       machine.succeed("useradd manual-sysuser")
 
 
-    machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+    machine.succeed("/run/current-system/specialisation/new_generation/bin/switch-to-configuration switch")
 
 
     with subtest("new-sysuser user is created after switching to new generation"):
diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
index 254bc8822f89..83f41a010661 100644
--- a/nixos/tests/taskserver.nix
+++ b/nixos/tests/taskserver.nix
@@ -70,7 +70,7 @@ in {
         anotherOrganisation.users = [ "bob" ];
       };
 
-      specialisation.manual-config.configuration = {
+      specialisation.manual_config.configuration = {
         services.taskserver.pki.manual = {
           ca.cert = snakeOil.cacert;
           server.cert = snakeOil.cert;
@@ -95,7 +95,7 @@ in {
     cfg = nodes.server.config.services.taskserver;
     portStr = toString cfg.listenPort;
     specialisations = "${nodes.server.system.build.toplevel}/specialisation";
-    newServerSystem = "${specialisations}/manual-config";
+    newServerSystem = "${specialisations}/manual_config";
     switchToNewServer = "${newServerSystem}/bin/switch-to-configuration test";
   in ''
     from shlex import quote
diff --git a/nixos/tests/thanos.nix b/nixos/tests/thanos.nix
index 5bdfab7b3573..ede73c6d577d 100644
--- a/nixos/tests/thanos.nix
+++ b/nixos/tests/thanos.nix
@@ -125,7 +125,7 @@ in import ./make-test-python.nix {
       # functionality actually reloads the prometheus service instead of
       # restarting it.
       specialisation = {
-        "prometheus-config-change" = {
+        "prometheus_config_change" = {
           configuration = {
             environment.systemPackages = [ pkgs.yq ];
 
