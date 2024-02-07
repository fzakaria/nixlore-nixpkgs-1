From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/system/boot/initrd-openvpn: remove scripted initrd support
Date: Wed, 07 Feb 2024 18:39:48 +0000
Message-ID: <287043.patch.d8e5324976cb@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043/commits/d8e5324976cbb13ec69ec68ead2b91057cfeb897
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and fixes the systemd stage1 support.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/system/boot/initrd-openvpn.nix | 21 +-------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 2530240628e4..4301af468b23 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -38,7 +38,7 @@ in
 
   };
 
-  config = mkIf (config.boot.initrd.network.enable && cfg.enable) {
+  config = mkIf (config.boot.initrd.systemd.network.enable && cfg.enable) {
     assertions = [
       {
         assertion = cfg.configuration != null;
@@ -49,16 +49,6 @@ in
     # Add kernel modules needed for OpenVPN
     boot.initrd.kernelModules = [ "tun" "tap" ];
 
-    # Add openvpn and ip binaries to the initrd
-    # The shared libraries are required for DNS resolution
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.openvpn}/bin/openvpn
-      copy_bin_and_libs ${pkgs.iproute2}/bin/ip
-
-      cp -pv ${pkgs.glibc}/lib/libresolv.so.2 $out/lib
-      cp -pv ${pkgs.glibc}/lib/libnss_dns.so.2 $out/lib
-    '';
-
     boot.initrd.systemd.storePaths = [
       "${pkgs.openvpn}/bin/openvpn"
       "${pkgs.iproute2}/bin/ip"
@@ -70,15 +60,6 @@ in
       "/etc/initrd.ovpn" = cfg.configuration;
     };
 
-    # openvpn --version would exit with 1 instead of 0
-    boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
-      $out/bin/openvpn --show-gateway
-    '';
-
-    boot.initrd.network.postCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      openvpn /etc/initrd.ovpn &
-    '';
-
     boot.initrd.systemd.services.openvpn = {
       wantedBy = [ "initrd.target" ];
       path = [ pkgs.iproute2 ];
