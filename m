From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/services.samba: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:06 +0000
Message-ID: <335631.patch.f0f841be8084@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/f0f841be8084c6bce5fadc824551ca23471dd365
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/samba.nix      | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index cb68a27b20dd..457a68d32973 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.samba;
 
@@ -23,8 +20,8 @@ in
   };
 
   imports = [
-    (mkRemovedOptionModule [ "services" "samba" "defaultShare" ] "")
-    (mkRemovedOptionModule [ "services" "samba" "syncPasswordsByPam" ] "This option has been removed by upstream, see https://bugzilla.samba.org/show_bug.cgi?id=10669#c10")
+    (lib.mkRemovedOptionModule [ "services" "samba" "defaultShare" ] "")
+    (lib.mkRemovedOptionModule [ "services" "samba" "syncPasswordsByPam" ] "This option has been removed by upstream, see https://bugzilla.samba.org/show_bug.cgi?id=10669#c10")
 
     (lib.mkRemovedOptionModule [ "services" "samba" "configText" ] ''
       Use services.samba.settings instead.
@@ -166,7 +163,7 @@ in
 
   ###### implementation
 
-  config = mkMerge
+  config = lib.mkMerge
     [ { assertions =
           [ { assertion = cfg.nsswins -> cfg.winbindd.enable;
               message   = "If services.samba.nsswins is enabled, then services.samba.winbindd.enable must also be enabled";
@@ -177,8 +174,8 @@ in
       (lib.mkIf cfg.enable {
         environment.etc."samba/smb.conf".source = configFile;
 
-        system.nssModules = optional cfg.nsswins cfg.package;
-        system.nssDatabases.hosts = optional cfg.nsswins "wins";
+        system.nssModules = lib.optional cfg.nsswins cfg.package;
+        system.nssDatabases.hosts = lib.optional cfg.nsswins "wins";
 
         systemd = {
           slices.system-samba = {
@@ -210,8 +207,8 @@ in
           setuid = true;
         };
 
-        networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 139 445 ];
-        networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 137 138 ];
+        networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 139 445 ];
+        networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ 137 138 ];
       })
 
       (lib.mkIf (cfg.enable && cfg.nmbd.enable) {
