From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/49] nixos/boot.initrd.network: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:13 +0000
Message-ID: <369420.patch.7ec69989b9c0@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/7ec69989b9c0ab5c4563dfa96c39c39b4e7ecc05
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-network.nix | 35 +++++++++-----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 179297619367..7fab06026df5 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.boot.initrd.network;
@@ -55,8 +52,8 @@ in
 
   options = {
 
-    boot.initrd.network.enable = mkOption {
-      type = types.bool;
+    boot.initrd.network.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Add network connectivity support to initrd. The network may be
@@ -73,8 +70,8 @@ in
       '';
     };
 
-    boot.initrd.network.flushBeforeStage2 = mkOption {
-      type = types.bool;
+    boot.initrd.network.flushBeforeStage2 = lib.mkOption {
+      type = lib.types.bool;
       default = !config.boot.initrd.systemd.enable;
       defaultText = "!config.boot.initrd.systemd.enable";
       description = ''
@@ -87,10 +84,10 @@ in
       '';
     };
 
-    boot.initrd.network.udhcpc.enable = mkOption {
+    boot.initrd.network.udhcpc.enable = lib.mkOption {
       default = config.networking.useDHCP && !config.boot.initrd.systemd.enable;
       defaultText = "networking.useDHCP";
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Enables the udhcpc service during stage 1 of the boot process. This
         defaults to {option}`networking.useDHCP`. Therefore, this useful if
@@ -98,9 +95,9 @@ in
       '';
     };
 
-    boot.initrd.network.udhcpc.extraArgs = mkOption {
+    boot.initrd.network.udhcpc.extraArgs = lib.mkOption {
       default = [ ];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       description = ''
         Additional command-line arguments passed verbatim to
         udhcpc if {option}`boot.initrd.network.enable` and
@@ -108,9 +105,9 @@ in
       '';
     };
 
-    boot.initrd.network.postCommands = mkOption {
+    boot.initrd.network.postCommands = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Shell commands to be executed after stage 1 of the
         boot has initialised the network.
@@ -119,16 +116,16 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     boot.initrd.kernelModules = [ "af_packet" ];
 
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.klibc}/lib/klibc/bin.static/ipconfig
     '';
 
-    boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (
-      mkBefore (
+    boot.initrd.preLVMCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (
+      lib.mkBefore (
         # Search for interface definitions in command line.
         ''
           ifaces=""
@@ -142,7 +139,7 @@ in
         ''
 
         # Otherwise, use DHCP.
-        + optionalString doDhcp ''
+        + lib.optionalString doDhcp ''
           # Bring up all interfaces.
           for iface in ${dhcpIfShellExpr}; do
             echo "bringing up network interface $iface..."
@@ -161,7 +158,7 @@ in
     );
 
     boot.initrd.postMountCommands =
-      mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable)
+      lib.mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable)
         ''
           for iface in $ifaces; do
             ip address flush dev "$iface"
