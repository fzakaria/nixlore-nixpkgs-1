From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests/incus: fix lvm, zfs, ovs tests
Date: Sat, 26 Apr 2025 03:51:11 +0000
Message-ID: <401937.patch.1aa2d898d164@nixpkgs.nixlore.dev>
In-Reply-To: <401937@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937/commits/1aa2d898d1647b6ba861baa1636f2986a498ef50
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/incus/default.nix     | 37 ++++++++++++++++++++++++++++---
 nixos/tests/incus/incus-tests.nix |  6 -----
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index 04d2fa4d4299..fb10fa56e0dd 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -18,6 +18,29 @@ let
     };
 in
 {
+  all = incusRunTest {
+    feature.user = true;
+
+    instances = {
+      c1 = {
+        type = "container";
+      };
+
+      vm1 = {
+        type = "virtual-machine";
+      };
+    };
+
+    network = {
+      ovs = true;
+    };
+
+    storage = {
+      lvm = true;
+      zfs = true;
+    };
+  };
+
   # appArmor = incusRunTest {
   #   all = true;
   #   appArmor = true;
@@ -29,9 +52,9 @@ in
     };
   };
 
-  # lvm = incusRunTest { storage.lvm = true; };
-  #
-  # openvswitch = incusRunTest { network.ovs = true; };
+  lvm = incusRunTest { storage.lvm = true; };
+
+  openvswitch = incusRunTest { network.ovs = true; };
 
   ui = runTest {
     imports = [ ./ui.nix ];
@@ -44,6 +67,14 @@ in
       vm1 = {
         type = "virtual-machine";
       };
+
+      # TODO never becomes available
+      # csm = {
+      #   type = "virtual-machine";
+      #   incusConfig.config = {
+      #     "security.csm" = true;
+      #   };
+      # };
     };
   };
 
diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index efc1554f25a6..56ed1f087803 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -6,12 +6,6 @@
 }:
 
 # TODO aarch64 vm filter
-# TODO CSM
-# with subtest("incus-user allows users to create instances"):
-#     server.succeed("su - testuser bash -c 'incus image import ${(images "systemd").container.metadata} ${(images "systemd").container.rootfs} --alias nixos'")
-#     server.succeed("su - testuser bash -c 'incus launch nixos instance2'")
-#     server.wait_for_instance("instance2", "user-1000")
-#
 let
   cfg = config.tests.incus;
 
