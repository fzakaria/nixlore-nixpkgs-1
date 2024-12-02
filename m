From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/53] nixos/networking.networkmanager: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:37 +0000
Message-ID: <361256.patch.0781a7ba72d0@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/0781a7ba72d0782a6d36228a664561f487543ce7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/networkmanager.nix    | 137 +++++++++---------
 1 file changed, 67 insertions(+), 70 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index d2d49ee2eeb9..8a2aea8aa1f9 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.networking.networkmanager;
   ini = pkgs.formats.ini { };
@@ -55,7 +52,7 @@ let
     });
   '';
 
-  ns = xs: pkgs.writeText "nameservers" (concatStrings (map (s: "nameserver ${s}\n") xs));
+  ns = xs: pkgs.writeText "nameservers" (lib.concatStrings (map (s: "nameserver ${s}\n") xs));
 
   overrideNameserversScript = pkgs.writeScript "02overridedns" ''
     #!/bin/sh
@@ -81,9 +78,9 @@ let
     pre-down = "pre-down.d/";
   };
 
-  macAddressOptWifi = mkOption {
-    type = types.either types.str (
-      types.enum [
+  macAddressOptWifi = lib.mkOption {
+    type = lib.types.either lib.types.str (
+      lib.types.enum [
         "permanent"
         "preserve"
         "random"
@@ -105,9 +102,9 @@ let
     '';
   };
 
-  macAddressOptEth = mkOption {
-    type = types.either types.str (
-      types.enum [
+  macAddressOptEth = lib.mkOption {
+    type = lib.types.either lib.types.str (
+      lib.types.enum [
         "permanent"
         "preserve"
         "random"
@@ -140,7 +137,7 @@ in
 {
 
   meta = {
-    maintainers = teams.freedesktop.members;
+    maintainers = lib.teams.freedesktop.members;
   };
 
   ###### interface
@@ -149,8 +146,8 @@ in
 
     networking.networkmanager = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to use NetworkManager to obtain an IP address and other
@@ -161,11 +158,11 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "networkmanager" { };
+      package = lib.mkPackageOption pkgs "networkmanager" { };
 
-      connectionConfig = mkOption {
+      connectionConfig = lib.mkOption {
         type =
-          with types;
+          with lib.types;
           attrsOf (
             nullOr (oneOf [
               bool
@@ -186,7 +183,7 @@ in
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = ini.type;
         default = { };
         description = ''
@@ -201,8 +198,8 @@ in
         '';
       };
 
-      unmanaged = mkOption {
-        type = types.listOf types.str;
+      unmanaged = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           List of interfaces that will not be managed by NetworkManager.
@@ -216,22 +213,22 @@ in
         '';
       };
 
-      plugins = mkOption {
+      plugins = lib.mkOption {
         type =
           let
-            networkManagerPluginPackage = types.package // {
+            networkManagerPluginPackage = lib.types.package // {
               description = "NetworkManager plug-in";
               check =
                 p:
                 lib.assertMsg
-                  (types.package.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin)
+                  (lib.types.package.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin)
                   ''
                     Package ‘${p.name}’, is not a NetworkManager plug-in.
                     Those need to have a ‘networkManagerPlugin’ attribute.
                   '';
             };
           in
-          types.listOf networkManagerPluginPackage;
+          lib.types.listOf networkManagerPluginPackage;
         default = [ ];
         description = ''
           List of NetworkManager plug-ins to enable.
@@ -239,8 +236,8 @@ in
         '';
       };
 
-      dhcp = mkOption {
-        type = types.enum [
+      dhcp = lib.mkOption {
+        type = lib.types.enum [
           "dhcpcd"
           "internal"
         ];
@@ -250,8 +247,8 @@ in
         '';
       };
 
-      logLevel = mkOption {
-        type = types.enum [
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
           "OFF"
           "ERR"
           "WARN"
@@ -265,8 +262,8 @@ in
         '';
       };
 
-      appendNameservers = mkOption {
-        type = types.listOf types.str;
+      appendNameservers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           A list of name servers that should be appended
@@ -274,8 +271,8 @@ in
         '';
       };
 
-      insertNameservers = mkOption {
-        type = types.listOf types.str;
+      insertNameservers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           A list of name servers that should be inserted before
@@ -288,8 +285,8 @@ in
       wifi = {
         macAddress = macAddressOptWifi;
 
-        backend = mkOption {
-          type = types.enum [
+        backend = lib.mkOption {
+          type = lib.types.enum [
             "wpa_supplicant"
             "iwd"
           ];
@@ -300,16 +297,16 @@ in
           '';
         };
 
-        powersave = mkOption {
-          type = types.nullOr types.bool;
+        powersave = lib.mkOption {
+          type = lib.types.nullOr lib.types.bool;
           default = null;
           description = ''
             Whether to enable Wi-Fi power saving.
           '';
         };
 
-        scanRandMacAddress = mkOption {
-          type = types.bool;
+        scanRandMacAddress = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to enable MAC address randomization of a Wi-Fi device
@@ -318,8 +315,8 @@ in
         };
       };
 
-      dns = mkOption {
-        type = types.enum [
+      dns = lib.mkOption {
+        type = lib.types.enum [
           "default"
           "dnsmasq"
           "systemd-resolved"
@@ -338,19 +335,19 @@ in
         '';
       };
 
-      dispatcherScripts = mkOption {
-        type = types.listOf (
-          types.submodule {
+      dispatcherScripts = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.submodule {
             options = {
-              source = mkOption {
-                type = types.path;
+              source = lib.mkOption {
+                type = lib.types.path;
                 description = ''
                   Path to the hook script.
                 '';
               };
 
-              type = mkOption {
-                type = types.enum (attrNames dispatcherTypesSubdirMap);
+              type = lib.mkOption {
+                type = lib.types.enum (lib.attrNames dispatcherTypesSubdirMap);
                 default = "basic";
                 description = ''
                   Dispatcher hook type. Look up the hooks described at
@@ -363,7 +360,7 @@ in
           }
         );
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ {
             source = pkgs.writeText "upHook" '''
               if [ "$2" != "up" ]; then
@@ -382,8 +379,8 @@ in
         '';
       };
 
-      enableStrongSwan = mkOption {
-        type = types.bool;
+      enableStrongSwan = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable the StrongSwan plugin.
@@ -398,7 +395,7 @@ in
       ensureProfiles = {
         profiles =
           with lib.types;
-          mkOption {
+          lib.mkOption {
             type = attrsOf (submodule {
               freeformType = ini.type;
 
@@ -456,9 +453,9 @@ in
               If `networking.resolvconf.enable` is true, attributes affecting the name resolution (such as `ignore-auto-dns`) may not end up changing `/etc/resolv.conf` as expected when other name services (for example `networking.dhcpcd`) are enabled. Run `resolvconf -l` in the terminal to see what each service produces.
             '';
           };
-        environmentFiles = mkOption {
+        environmentFiles = lib.mkOption {
           default = [ ];
-          type = types.listOf types.path;
+          type = lib.types.listOf lib.types.path;
           example = [ "/run/secrets/network-manager.env" ];
           description = ''
             Files to load as environment file. Environment variables from this file
@@ -470,15 +467,15 @@ in
   };
 
   imports = [
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "packages" ]
       [ "networking" "networkmanager" "plugins" ]
     )
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "useDnsmasq" ]
       [ "networking" "networkmanager" "dns" ]
     )
-    (mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
       This option was removed in favour of `networking.networkmanager.settings`,
       which accepts structured nix-code equivalent to the ini
       and allows for overriding settings.
@@ -493,14 +490,14 @@ in
          };
       ```
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
       This option was removed, because using bundled FCC unlock scripts is risky,
       might conflict with vendor-provided unlock scripts, and should
       be a conscious decision on a per-device basis.
       Instead it's recommended to use the
       `networking.modemmanager.fccUnlockScripts` option.
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
       This option was removed because allowing (multiple) regular users to
       override host entries affecting the whole system opens up a huge attack
       vector. There seem to be very rare cases where this might be useful.
@@ -508,10 +505,10 @@ in
       them via the DNS server in your network, or use environment.etc
       to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
       This option was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
     '')
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "fccUnlockScripts" ]
       [ "networking" "modemmanager" "fccUnlockScripts" ]
     )
@@ -519,7 +516,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
@@ -546,15 +543,15 @@ in
       // builtins.listToAttrs (
         map (
           pkg:
-          nameValuePair "NetworkManager/${pkg.networkManagerPlugin}" {
+          lib.nameValuePair "NetworkManager/${pkg.networkManagerPlugin}" {
             source = "${pkg}/lib/NetworkManager/${pkg.networkManagerPlugin}";
           }
         ) cfg.plugins
       )
-      // optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ]) {
+      // lib.optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ]) {
         "NetworkManager/dispatcher.d/02overridedns".source = overrideNameserversScript;
       }
-      // listToAttrs (
+      // lib.listToAttrs (
         lib.imap1 (i: s: {
           name = "NetworkManager/dispatcher.d/${
             dispatcherTypesSubdirMap.${s.type}
@@ -629,7 +626,7 @@ in
       aliases = [ "dbus-org.freedesktop.nm-dispatcher.service" ];
     };
 
-    systemd.services.NetworkManager-ensure-profiles = mkIf (cfg.ensureProfiles.profiles != { }) {
+    systemd.services.NetworkManager-ensure-profiles = lib.mkIf (cfg.ensureProfiles.profiles != { }) {
       description = "Ensure that NetworkManager declarative profiles are created";
       wantedBy = [ "multi-user.target" ];
       before = [ "network-online.target" ];
@@ -655,8 +652,8 @@ in
     };
 
     # Turn off NixOS' network management when networking is managed entirely by NetworkManager
-    networking = mkMerge [
-      (mkIf (!delegateWireless) {
+    networking = lib.mkMerge [
+      (lib.mkIf (!delegateWireless) {
         useDHCP = false;
       })
 
@@ -672,11 +669,11 @@ in
         ];
       }
 
-      (mkIf cfg.enableStrongSwan {
+      (lib.mkIf cfg.enableStrongSwan {
         networkmanager.plugins = [ pkgs.networkmanager_strongswan ];
       })
 
-      (mkIf enableIwd {
+      (lib.mkIf enableIwd {
         wireless.iwd.enable = true;
       })
 
@@ -704,8 +701,8 @@ in
 
     services.dbus.packages =
       packages
-      ++ optional cfg.enableStrongSwan pkgs.strongswanNM
-      ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
+      ++ lib.optional cfg.enableStrongSwan pkgs.strongswanNM
+      ++ lib.optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
 
     services.udev.packages = packages;
   };
