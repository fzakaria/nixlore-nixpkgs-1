From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] nixosTests.fsck{,-systemd-stage-1}: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:23 +0000
Message-ID: <414711.patch.bc32ab809c27@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/bc32ab809c27f95b05b240c94e1eb303d2325df8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 10 ++++++++--
 nixos/tests/fsck.nix      | 31 ++++++++++++-------------------
 2 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d2940b2c437f..df73a3b2a930 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -557,8 +557,14 @@ in
   froide-govplan = runTest ./web-apps/froide-govplan.nix;
   frp = runTest ./frp.nix;
   frr = runTest ./frr.nix;
-  fsck = handleTest ./fsck.nix { };
-  fsck-systemd-stage-1 = handleTest ./fsck.nix { systemdStage1 = true; };
+  fsck = runTest {
+    imports = [ ./fsck.nix ];
+    _module.args.systemdStage1 = false;
+  };
+  fsck-systemd-stage-1 = runTest {
+    imports = [ ./fsck.nix ];
+    _module.args.systemdStage1 = true;
+  };
   ft2-clone = runTest ./ft2-clone.nix;
   legit = runTest ./legit.nix;
   mimir = runTest ./mimir.nix;
diff --git a/nixos/tests/fsck.nix b/nixos/tests/fsck.nix
index a5c4ba581305..c5fcf80699e3 100644
--- a/nixos/tests/fsck.nix
+++ b/nixos/tests/fsck.nix
@@ -1,29 +1,22 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-  systemdStage1 ? false,
-}:
+{ systemdStage1, ... }:
 
-import ./make-test-python.nix {
+{
   name = "fsck";
 
-  nodes.machine =
-    { lib, ... }:
-    {
-      virtualisation.emptyDiskImages = [ 1 ];
+  nodes.machine = {
+    virtualisation.emptyDiskImages = [ 1 ];
 
-      virtualisation.fileSystems = {
-        "/mnt" = {
-          device = "/dev/vdb";
-          fsType = "ext4";
-          autoFormat = true;
-        };
+    virtualisation.fileSystems = {
+      "/mnt" = {
+        device = "/dev/vdb";
+        fsType = "ext4";
+        autoFormat = true;
       };
-
-      boot.initrd.systemd.enable = systemdStage1;
     };
 
+    boot.initrd.systemd.enable = systemdStage1;
+  };
+
   testScript =
     { nodes, ... }:
     let
