From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: add lvm to storage test
Date: Sat, 23 Nov 2024 18:16:51 +0000
Message-ID: <358528.patch.496390848dbb@nixpkgs.nixlore.dev>
In-Reply-To: <358528@nixpkgs.nixlore.dev>
References: <358528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358528/commits/496390848dbb194d7de1435413834a057a766ed1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/incus/storage.nix | 98 +++++++++++++++++++++++------------
 1 file changed, 64 insertions(+), 34 deletions(-)

diff --git a/nixos/tests/incus/storage.nix b/nixos/tests/incus/storage.nix
index 05ea6ba996eb..2ca5dfcd0624 100644
--- a/nixos/tests/incus/storage.nix
+++ b/nixos/tests/incus/storage.nix
@@ -13,42 +13,72 @@ import ../make-test-python.nix (
       maintainers = lib.teams.lxc.members;
     };
 
-    nodes.machine =
-      { lib, ... }:
-      {
-        boot.supportedFilesystems = [ "zfs" ];
-        boot.zfs.forceImportRoot = false;
-        environment.systemPackages = [ pkgs.parted ];
-        networking.hostId = "01234567";
-        networking.nftables.enable = true;
-
-        virtualisation = {
-          emptyDiskImages = [ 2048 ];
-          incus = {
-            enable = true;
-            package = incus;
-          };
+    nodes.machine = {
+      boot.supportedFilesystems = [ "zfs" ];
+      boot.zfs.forceImportRoot = false;
+
+      environment.systemPackages = [ pkgs.parted ];
+
+      networking.hostId = "01234567";
+      networking.nftables.enable = true;
+
+      services.lvm = {
+        boot.thin.enable = true;
+        dmeventd.enable = true;
+      };
+
+      virtualisation = {
+        emptyDiskImages = [
+          2048
+          2048
+        ];
+        incus = {
+          enable = true;
+          package = incus;
         };
       };
+    };
+
+    testScript = # python
+      ''
+        machine.wait_for_unit("incus.service")
+
+        with subtest("Verify zfs pool created and usable"):
+            machine.succeed(
+                "zpool status",
+                "parted --script /dev/vdb mklabel gpt",
+                "zpool create zfs_pool /dev/vdb",
+            )
+
+            machine.succeed("incus storage create zfs_pool zfs source=zfs_pool/incus")
+            machine.succeed("zfs list zfs_pool/incus")
+
+            machine.succeed("incus storage volume create zfs_pool test_fs --type filesystem")
+            machine.succeed("incus storage volume create zfs_pool test_vol --type block")
+
+            machine.succeed("incus storage show zfs_pool")
+            machine.succeed("incus storage volume list zfs_pool")
+            machine.succeed("incus storage volume show zfs_pool test_fs")
+            machine.succeed("incus storage volume show zfs_pool test_vol")
+
+            machine.succeed("incus create zfs1 --empty --storage zfs_pool")
+            machine.succeed("incus list zfs1")
+
+        with subtest("Verify lvm pool created and usable"):
+            machine.succeed("incus storage create lvm_pool lvm source=/dev/vdc lvm.vg_name=incus_pool")
+            machine.succeed("vgs incus_pool")
+
+            machine.succeed("incus storage volume create lvm_pool test_fs --type filesystem")
+            machine.succeed("incus storage volume create lvm_pool test_vol --type block")
+
+            machine.succeed("incus storage show lvm_pool")
+
+            machine.succeed("incus storage volume list lvm_pool")
+            machine.succeed("incus storage volume show lvm_pool test_fs")
+            machine.succeed("incus storage volume show lvm_pool test_vol")
 
-    testScript = ''
-      machine.wait_for_unit("incus.service")
-
-      with subtest("Verify zfs pool created and usable"):
-        machine.succeed(
-            "zpool status",
-            "parted --script /dev/vdb mklabel gpt",
-            "zpool create zfs_pool /dev/vdb",
-        )
-
-        machine.succeed("incus storage create zfs_pool zfs source=zfs_pool/incus")
-        machine.succeed("zfs list zfs_pool/incus")
-        machine.succeed("incus storage volume create zfs_pool test_fs --type filesystem")
-        machine.succeed("incus storage volume create zfs_pool test_vol --type block")
-        machine.succeed("incus storage show zfs_pool")
-        machine.succeed("incus storage volume list zfs_pool")
-        machine.succeed("incus storage volume show zfs_pool test_fs")
-        machine.succeed("incus storage volume show zfs_pool test_vol")
-    '';
+            machine.succeed("incus create lvm1 --empty --storage zfs_pool")
+            machine.succeed("incus list lvm1")
+      '';
   }
 )
