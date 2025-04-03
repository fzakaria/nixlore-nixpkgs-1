From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.bees: migrate to runTest
Date: Thu, 03 Apr 2025 16:50:07 +0000
Message-ID: <395794.patch.6a1662f75424@nixpkgs.nixlore.dev>
In-Reply-To: <395794@nixpkgs.nixlore.dev>
References: <395794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395794/commits/6a1662f75424d31e8cbfdd66275ced1c4b073714
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/bees.nix      | 130 +++++++++++++++++++-------------------
 2 files changed, 65 insertions(+), 67 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5ffcaccf17f9..cfa32d78cc7e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -229,7 +229,7 @@ in
   bazarr = runTest ./bazarr.nix;
   bcachefs = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix;
   beanstalkd = runTest ./beanstalkd.nix;
-  bees = handleTest ./bees.nix { };
+  bees = runTest ./bees.nix;
   benchexec = handleTest ./benchexec.nix { };
   binary-cache = runTest {
     imports = [ ./binary-cache.nix ];
diff --git a/nixos/tests/bees.nix b/nixos/tests/bees.nix
index 7d0bd6735ee5..b9e38b385d3c 100644
--- a/nixos/tests/bees.nix
+++ b/nixos/tests/bees.nix
@@ -1,74 +1,72 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "bees";
+{ lib, pkgs, ... }:
+{
+  name = "bees";
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        boot.initrd.postDeviceCommands = ''
-          ${pkgs.btrfs-progs}/bin/mkfs.btrfs -f -L aux1 /dev/vdb
-          ${pkgs.btrfs-progs}/bin/mkfs.btrfs -f -L aux2 /dev/vdc
-        '';
-        virtualisation.emptyDiskImages = [
-          4096
-          4096
-        ];
-        virtualisation.fileSystems = {
-          "/aux1" = {
-            # filesystem configured to be deduplicated
-            device = "/dev/disk/by-label/aux1";
-            fsType = "btrfs";
-          };
-          "/aux2" = {
-            # filesystem not configured to be deduplicated
-            device = "/dev/disk/by-label/aux2";
-            fsType = "btrfs";
-          };
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      boot.initrd.postDeviceCommands = ''
+        ${pkgs.btrfs-progs}/bin/mkfs.btrfs -f -L aux1 /dev/vdb
+        ${pkgs.btrfs-progs}/bin/mkfs.btrfs -f -L aux2 /dev/vdc
+      '';
+      virtualisation.emptyDiskImages = [
+        4096
+        4096
+      ];
+      virtualisation.fileSystems = {
+        "/aux1" = {
+          # filesystem configured to be deduplicated
+          device = "/dev/disk/by-label/aux1";
+          fsType = "btrfs";
+        };
+        "/aux2" = {
+          # filesystem not configured to be deduplicated
+          device = "/dev/disk/by-label/aux2";
+          fsType = "btrfs";
         };
-        services.beesd.filesystems = {
-          aux1 = {
-            spec = "LABEL=aux1";
-            hashTableSizeMB = 16;
-            verbosity = "debug";
-          };
+      };
+      services.beesd.filesystems = {
+        aux1 = {
+          spec = "LABEL=aux1";
+          hashTableSizeMB = 16;
+          verbosity = "debug";
         };
       };
+    };
 
-    testScript =
-      let
-        someContentIsShared =
-          loc:
-          pkgs.writeShellScript "some-content-is-shared" ''
-            [[ $(btrfs fi du -s --raw ${lib.escapeShellArg loc}/dedup-me-{1,2} | awk 'BEGIN { count=0; } NR>1 && $3 == 0 { count++ } END { print count }') -eq 0 ]]
-          '';
-      in
-      ''
-        # shut down the instance started by systemd at boot, so we can test our test procedure
-        machine.succeed("systemctl stop beesd@aux1.service")
+  testScript =
+    let
+      someContentIsShared =
+        loc:
+        pkgs.writeShellScript "some-content-is-shared" ''
+          [[ $(btrfs fi du -s --raw ${lib.escapeShellArg loc}/dedup-me-{1,2} | awk 'BEGIN { count=0; } NR>1 && $3 == 0 { count++ } END { print count }') -eq 0 ]]
+        '';
+    in
+    ''
+      # shut down the instance started by systemd at boot, so we can test our test procedure
+      machine.succeed("systemctl stop beesd@aux1.service")
 
-        machine.succeed(
-            "dd if=/dev/urandom of=/aux1/dedup-me-1 bs=1M count=8",
-            "cp --reflink=never /aux1/dedup-me-1 /aux1/dedup-me-2",
-            "cp --reflink=never /aux1/* /aux2/",
-            "sync",
-        )
-        machine.fail(
-            "${someContentIsShared "/aux1"}",
-            "${someContentIsShared "/aux2"}",
-        )
-        machine.succeed("systemctl start beesd@aux1.service")
+      machine.succeed(
+          "dd if=/dev/urandom of=/aux1/dedup-me-1 bs=1M count=8",
+          "cp --reflink=never /aux1/dedup-me-1 /aux1/dedup-me-2",
+          "cp --reflink=never /aux1/* /aux2/",
+          "sync",
+      )
+      machine.fail(
+          "${someContentIsShared "/aux1"}",
+          "${someContentIsShared "/aux2"}",
+      )
+      machine.succeed("systemctl start beesd@aux1.service")
 
-        # assert that "Set Shared" column is nonzero
-        machine.wait_until_succeeds(
-            "${someContentIsShared "/aux1"}",
-        )
-        machine.fail("${someContentIsShared "/aux2"}")
+      # assert that "Set Shared" column is nonzero
+      machine.wait_until_succeeds(
+          "${someContentIsShared "/aux1"}",
+      )
+      machine.fail("${someContentIsShared "/aux2"}")
 
-        # assert that 16MB hash table size requested was honored
-        machine.succeed(
-            "[[ $(stat -c %s /aux1/.beeshome/beeshash.dat) = $(( 16 * 1024 * 1024)) ]]"
-        )
-      '';
-  }
-)
+      # assert that 16MB hash table size requested was honored
+      machine.succeed(
+          "[[ $(stat -c %s /aux1/.beeshome/beeshash.dat) = $(( 16 * 1024 * 1024)) ]]"
+      )
+    '';
+}
