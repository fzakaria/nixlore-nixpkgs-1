From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/49] nixos/boot.initrd.network.openvpn: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:14 +0000
Message-ID: <369420.patch.6920ec83163a@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/6920ec83163ae43c4f40d866ce8fcf1c841ae53f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-openvpn.nix | 21 +++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 450cff92440c..46c4fc2cfae3 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.boot.initrd.network.openvpn;
@@ -17,8 +14,8 @@ in
 
   options = {
 
-    boot.initrd.network.openvpn.enable = mkOption {
-      type = types.bool;
+    boot.initrd.network.openvpn.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Starts an OpenVPN client during initrd boot. It can be used to e.g.
@@ -28,8 +25,8 @@ in
       '';
     };
 
-    boot.initrd.network.openvpn.configuration = mkOption {
-      type = types.path; # Same type as boot.initrd.secrets
+    boot.initrd.network.openvpn.configuration = lib.mkOption {
+      type = lib.types.path; # Same type as boot.initrd.secrets
       description = ''
         The configuration file for OpenVPN.
 
@@ -38,12 +35,12 @@ in
         is stored insecurely in the global Nix store.
         :::
       '';
-      example = literalExpression "./configuration.ovpn";
+      example = lib.literalExpression "./configuration.ovpn";
     };
 
   };
 
-  config = mkIf (config.boot.initrd.network.enable && cfg.enable) {
+  config = lib.mkIf (config.boot.initrd.network.enable && cfg.enable) {
     assertions = [
       {
         assertion = cfg.configuration != null;
@@ -59,7 +56,7 @@ in
 
     # Add openvpn and ip binaries to the initrd
     # The shared libraries are required for DNS resolution
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.openvpn}/bin/openvpn
       copy_bin_and_libs ${pkgs.iproute2}/bin/ip
 
@@ -79,11 +76,11 @@ in
     };
 
     # openvpn --version would exit with 1 instead of 0
-    boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommandsTest = lib.mkIf (!config.boot.initrd.systemd.enable) ''
       $out/bin/openvpn --show-gateway
     '';
 
-    boot.initrd.network.postCommands = mkIf (!config.boot.initrd.systemd.enable) ''
+    boot.initrd.network.postCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
       openvpn /etc/initrd.ovpn &
     '';
 
