From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.bcachefs: migrate to runTest
Date: Tue, 01 Apr 2025 19:29:34 +0000
Message-ID: <395257.patch.fe5391e180cd@nixpkgs.nixlore.dev>
In-Reply-To: <395257@nixpkgs.nixlore.dev>
References: <395257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395257/commits/fe5391e180cd8ed9c03c9325ddfc00fdd7895695
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/bcachefs.nix  | 72 +++++++++++++++++++--------------------
 2 files changed, 36 insertions(+), 38 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1fe552bbc1f..754f97cec858 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -227,7 +227,7 @@ in
   ayatana-indicators = runTest ./ayatana-indicators.nix;
   babeld = runTest ./babeld.nix;
   bazarr = runTest ./bazarr.nix;
-  bcachefs = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix { };
+  bcachefs = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix;
   beanstalkd = handleTest ./beanstalkd.nix { };
   bees = handleTest ./bees.nix { };
   benchexec = handleTest ./benchexec.nix { };
diff --git a/nixos/tests/bcachefs.nix b/nixos/tests/bcachefs.nix
index 05855ecdc1b7..868c6b347adb 100644
--- a/nixos/tests/bcachefs.nix
+++ b/nixos/tests/bcachefs.nix
@@ -1,40 +1,38 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "bcachefs";
-    meta.maintainers = with pkgs.lib.maintainers; [ Madouura ];
+{ pkgs, ... }:
+{
+  name = "bcachefs";
+  meta.maintainers = with pkgs.lib.maintainers; [ Madouura ];
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        virtualisation.emptyDiskImages = [ 4096 ];
-        networking.hostId = "deadbeef";
-        boot.supportedFilesystems = [ "bcachefs" ];
-        environment.systemPackages = with pkgs; [
-          parted
-          keyutils
-        ];
-      };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.emptyDiskImages = [ 4096 ];
+      networking.hostId = "deadbeef";
+      boot.supportedFilesystems = [ "bcachefs" ];
+      environment.systemPackages = with pkgs; [
+        parted
+        keyutils
+      ];
+    };
 
-    testScript = ''
-      machine.succeed("modprobe bcachefs")
-      machine.succeed("bcachefs version")
-      machine.succeed("ls /dev")
+  testScript = ''
+    machine.succeed("modprobe bcachefs")
+    machine.succeed("bcachefs version")
+    machine.succeed("ls /dev")
 
-      machine.succeed(
-          "mkdir /tmp/mnt",
-          "udevadm settle",
-          "parted --script /dev/vdb mklabel msdos",
-          "parted --script /dev/vdb -- mkpart primary 1024M 50% mkpart primary 50% -1s",
-          "udevadm settle",
-          "echo password | bcachefs format --encrypted --metadata_replicas 2 --label vtest /dev/vdb1 /dev/vdb2",
-          "echo password | bcachefs unlock -k session /dev/vdb1",
-          "echo password | mount -t bcachefs /dev/vdb1:/dev/vdb2 /tmp/mnt",
-          "udevadm settle",
-          "bcachefs fs usage /tmp/mnt",
-          "umount /tmp/mnt",
-          "udevadm settle",
-      )
-    '';
-  }
-)
+    machine.succeed(
+        "mkdir /tmp/mnt",
+        "udevadm settle",
+        "parted --script /dev/vdb mklabel msdos",
+        "parted --script /dev/vdb -- mkpart primary 1024M 50% mkpart primary 50% -1s",
+        "udevadm settle",
+        "echo password | bcachefs format --encrypted --metadata_replicas 2 --label vtest /dev/vdb1 /dev/vdb2",
+        "echo password | bcachefs unlock -k session /dev/vdb1",
+        "echo password | mount -t bcachefs /dev/vdb1:/dev/vdb2 /tmp/mnt",
+        "udevadm settle",
+        "bcachefs fs usage /tmp/mnt",
+        "umount /tmp/mnt",
+        "udevadm settle",
+    )
+  '';
+}
