From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/incus: fix multi-system support
Date: Mon, 23 Dec 2024 03:32:57 +0000
Message-ID: <367541.patch.e020e1909f1c@nixpkgs.nixlore.dev>
In-Reply-To: <367541@nixpkgs.nixlore.dev>
References: <367541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367541/commits/e020e1909f1c79fe807f4126d74551088d2a96b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e95bbbc344f6c5d628d7f0c55e82a426a26e9df)
---
 nixos/tests/all-tests.nix          |  4 ++--
 nixos/tests/incus/default.nix      | 23 +++++++++++++++--------
 nixos/tests/incus/incus-tests.nix  |  2 +-
 nixos/tests/incus/lxd-to-incus.nix |  6 +++---
 nixos/tests/incus/ui.nix           |  4 ++--
 5 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ffcf2d3fba45..23904696cc2c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -464,8 +464,8 @@ in {
   iftop = handleTest ./iftop.nix {};
   immich = handleTest ./web-apps/immich.nix {};
   incron = handleTest ./incron.nix {};
-  incus = pkgs.recurseIntoAttrs (handleTest ./incus { lts = false; });
-  incus-lts = pkgs.recurseIntoAttrs (handleTest ./incus { });
+  incus = pkgs.recurseIntoAttrs (handleTest ./incus { lts = false; inherit system pkgs; });
+  incus-lts = pkgs.recurseIntoAttrs (handleTest ./incus { inherit system pkgs; });
   influxdb = handleTest ./influxdb.nix {};
   influxdb2 = handleTest ./influxdb2.nix {};
   initrd-network-openvpn = handleTestOn [ "x86_64-linux" "i686-linux" ] ./initrd-network-openvpn {};
diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index 525b07ae2948..99a410f8ae5b 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -1,4 +1,7 @@
 {
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../../.. { inherit system config; },
   lts ? true,
   ...
 }:
@@ -7,36 +10,40 @@ let
 in
 {
   all = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     allTests = true;
   };
 
   container = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     instanceContainer = true;
   };
 
   lvm = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     storageLvm = true;
   };
 
-  lxd-to-incus = import ./lxd-to-incus.nix { };
+  lxd-to-incus = import ./lxd-to-incus.nix {
+    inherit lts pkgs system;
+  };
 
   openvswitch = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     networkOvs = true;
   };
 
-  ui = import ./ui.nix { };
+  ui = import ./ui.nix {
+    inherit lts pkgs system;
+  };
 
   virtual-machine = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     instanceVm = true;
   };
 
   zfs = incusTest {
-    inherit lts;
+    inherit lts pkgs system;
     storageLvm = true;
   };
 }
diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 9c8a98998bc7..04c7705efe4d 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -445,7 +445,7 @@ import ../make-test-python.nix (
                 machine.succeed("incus storage volume show lvm_pool test_fs")
                 machine.succeed("incus storage volume show lvm_pool test_vol")
 
-                machine.succeed("incus create lvm1 --empty --storage zfs_pool")
+                machine.succeed("incus create lvm1 --empty --storage lvm_pool")
                 machine.succeed("incus list lvm1")
           '';
   }
diff --git a/nixos/tests/incus/lxd-to-incus.nix b/nixos/tests/incus/lxd-to-incus.nix
index 66f78cbd33b4..db1ef4d5c6a4 100644
--- a/nixos/tests/incus/lxd-to-incus.nix
+++ b/nixos/tests/incus/lxd-to-incus.nix
@@ -3,7 +3,7 @@ import ../make-test-python.nix (
   {
     pkgs,
     lib,
-    incus ? pkgs.incus-lts,
+    lts ? true,
     ...
   }:
 
@@ -21,7 +21,7 @@ import ../make-test-python.nix (
     };
 
     nodes.machine =
-      { lib, ... }:
+      { ... }:
       {
         virtualisation = {
           diskSize = 6144;
@@ -72,7 +72,7 @@ import ../make-test-python.nix (
 
           incus = {
             enable = true;
-            package = incus;
+            package = if lts then pkgs.incus-lts else pkgs.incus;
           };
         };
         networking.nftables.enable = true;
diff --git a/nixos/tests/incus/ui.nix b/nixos/tests/incus/ui.nix
index 16cd31db02e9..6ab9ad0dd731 100644
--- a/nixos/tests/incus/ui.nix
+++ b/nixos/tests/incus/ui.nix
@@ -2,7 +2,7 @@ import ../make-test-python.nix (
   {
     pkgs,
     lib,
-    incus ? pkgs.incus-lts,
+    lts ? true,
     ...
   }:
   {
@@ -18,7 +18,7 @@ import ../make-test-python.nix (
         virtualisation = {
           incus = {
             enable = true;
-            package = incus;
+            package = if lts then pkgs.incus-lts else pkgs.incus;
           };
           incus.ui.enable = true;
         };
