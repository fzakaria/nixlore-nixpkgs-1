From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/filesystems-overlayfs: format
Date: Mon, 09 Sep 2024 12:16:54 +0000
Message-ID: <340763.patch.fbaa0f529b53@nixpkgs.nixlore.dev>
In-Reply-To: <340763@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763/commits/fbaa0f529b53e62f56d5e406994b332f4d3ac272
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/filesystems-overlayfs.nix | 60 ++++++++++++++-------------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
index faac9078a520..79c75af81f1b 100644
--- a/nixos/tests/filesystems-overlayfs.nix
+++ b/nixos/tests/filesystems-overlayfs.nix
@@ -24,40 +24,42 @@ in
 
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
-  nodes.machine = { config, pkgs, ... }: {
-    boot.initrd.systemd.enable = true;
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      boot.initrd.systemd.enable = true;
 
-    virtualisation.fileSystems = {
-      "/initrd-overlay" = {
-        overlay = {
-          lowerdir = [ initrdLowerdir ];
-          upperdir = "/.rw-initrd-overlay/upper";
-          workdir = "/.rw-initrd-overlay/work";
+      virtualisation.fileSystems = {
+        "/initrd-overlay" = {
+          overlay = {
+            lowerdir = [ initrdLowerdir ];
+            upperdir = "/.rw-initrd-overlay/upper";
+            workdir = "/.rw-initrd-overlay/work";
+          };
+          neededForBoot = true;
         };
-        neededForBoot = true;
-      };
-      "/userspace-overlay" = {
-        overlay = {
-          lowerdir = [ userspaceLowerdir ];
-          upperdir = "/.rw-userspace-overlay/upper";
-          workdir = "/.rw-userspace-overlay/work";
+        "/userspace-overlay" = {
+          overlay = {
+            lowerdir = [ userspaceLowerdir ];
+            upperdir = "/.rw-userspace-overlay/upper";
+            workdir = "/.rw-userspace-overlay/work";
+          };
+        };
+        "/ro-initrd-overlay" = {
+          overlay.lowerdir = [
+            initrdLowerdir
+            initrdLowerdir2
+          ];
+          neededForBoot = true;
+        };
+        "/ro-userspace-overlay" = {
+          overlay.lowerdir = [
+            userspaceLowerdir
+            userspaceLowerdir2
+          ];
         };
-      };
-      "/ro-initrd-overlay" = {
-        overlay.lowerdir = [
-          initrdLowerdir
-          initrdLowerdir2
-        ];
-        neededForBoot = true;
-      };
-      "/ro-userspace-overlay" = {
-        overlay.lowerdir = [
-          userspaceLowerdir
-          userspaceLowerdir2
-        ];
       };
     };
-  };
 
   testScript = ''
     machine.wait_for_unit("default.target")
