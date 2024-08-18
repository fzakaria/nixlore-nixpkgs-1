From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos/networking.dhcpcd: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:44 +0000
Message-ID: <335631.patch.630754ae201e@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/630754ae201efe4ea340b546bb6b108b35ab27c9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 87 ++++++++++----------
 1 file changed, 42 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index a88ce0f1b5a5..9b3269e965f5 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -1,28 +1,25 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   dhcpcd = if !config.boot.isContainer then pkgs.dhcpcd else pkgs.dhcpcd.override { udev = null; };
 
   cfg = config.networking.dhcpcd;
 
-  interfaces = attrValues config.networking.interfaces;
+  interfaces = lib.attrValues config.networking.interfaces;
 
   enableDHCP = config.networking.dhcpcd.enable &&
-        (config.networking.useDHCP || any (i: i.useDHCP == true) interfaces);
+        (config.networking.useDHCP || lib.any (i: i.useDHCP == true) interfaces);
 
   enableNTPService = (config.services.ntp.enable || config.services.ntpd-rs.enable || config.services.openntpd.enable || config.services.chrony.enable);
 
   # Don't start dhcpcd on explicitly configured interfaces or on
   # interfaces that are part of a bridge, bond or sit device.
   ignoredInterfaces =
-    map (i: i.name) (filter (i: if i.useDHCP != null then !i.useDHCP else i.ipv4.addresses != [ ]) interfaces)
-    ++ mapAttrsToList (i: _: i) config.networking.sits
-    ++ concatLists (attrValues (mapAttrs (n: v: v.interfaces) config.networking.bridges))
-    ++ flatten (concatMap (i: attrNames (filterAttrs (_: config: config.type != "internal") i.interfaces)) (attrValues config.networking.vswitches))
-    ++ concatLists (attrValues (mapAttrs (n: v: v.interfaces) config.networking.bonds))
+    map (i: i.name) (lib.filter (i: if i.useDHCP != null then !i.useDHCP else i.ipv4.addresses != [ ]) interfaces)
+    ++ lib.mapAttrsToList (i: _: i) config.networking.sits
+    ++ lib.concatLists (lib.attrValues (lib.mapAttrs (n: v: v.interfaces) config.networking.bridges))
+    ++ lib.flatten (lib.concatMap (i: lib.attrNames (lib.filterAttrs (_: config: config.type != "internal") i.interfaces)) (lib.attrValues config.networking.vswitches))
+    ++ lib.concatLists (lib.attrValues (lib.mapAttrs (n: v: v.interfaces) config.networking.bonds))
     ++ config.networking.dhcpcd.denyInterfaces;
 
   arrayAppendOrNull = a1: a2: if a1 == null && a2 == null then null
@@ -33,11 +30,11 @@ let
   # we need to provide dhcp just for those interfaces.
   allowInterfaces = arrayAppendOrNull cfg.allowInterfaces
     (if !config.networking.useDHCP && enableDHCP then
-      map (i: i.name) (filter (i: i.useDHCP == true) interfaces) else null);
+      map (i: i.name) (lib.filter (i: i.useDHCP == true) interfaces) else null);
 
-  staticIPv6Addresses = map (i: i.name) (filter (i: i.ipv6.addresses != [ ]) interfaces);
+  staticIPv6Addresses = map (i: i.name) (lib.filter (i: i.ipv6.addresses != [ ]) interfaces);
 
-  noIPv6rs = concatStringsSep "\n" (map (name: ''
+  noIPv6rs = lib.concatStringsSep "\n" (map (name: ''
     interface ${name}
     noipv6rs
   '') staticIPv6Addresses);
@@ -66,7 +63,7 @@ let
       denyinterfaces ${toString ignoredInterfaces} lo peth* vif* tap* tun* virbr* vnet* vboxnet* sit*
 
       # Use the list of allowed interfaces if specified
-      ${optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
+      ${lib.optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
 
       # Immediately fork to background if specified, otherwise wait for IP address to be assigned
       ${{
@@ -78,13 +75,13 @@ let
         if-carrier-up = "";
       }.${cfg.wait}}
 
-      ${optionalString (config.networking.enableIPv6 == false) ''
+      ${lib.optionalString (config.networking.enableIPv6 == false) ''
         # Don't solicit or accept IPv6 Router Advertisements and DHCPv6 if disabled IPv6
         noipv6
       ''}
 
-      ${optionalString (config.networking.enableIPv6 && cfg.IPv6rs == null && staticIPv6Addresses != [ ]) noIPv6rs}
-      ${optionalString (config.networking.enableIPv6 && cfg.IPv6rs == false) ''
+      ${lib.optionalString (config.networking.enableIPv6 && cfg.IPv6rs == null && staticIPv6Addresses != [ ]) noIPv6rs}
+      ${lib.optionalString (config.networking.enableIPv6 && cfg.IPv6rs == false) ''
         noipv6rs
       ''}
 
@@ -92,16 +89,16 @@ let
     '';
 
   exitHook = pkgs.writeText "dhcpcd.exit-hook" ''
-    ${optionalString enableNTPService ''
+    ${lib.optionalString enableNTPService ''
       if [ "$reason" = BOUND -o "$reason" = REBOOT ]; then
         # Restart ntpd. We need to restart it to make sure that it will actually do something:
         # if ntpd cannot resolve the server hostnames in its config file, then it will never do
         # anything ever again ("couldn't resolve ..., giving up on it"), so we silently lose
         # time synchronisation. This also applies to openntpd.
-        ${optionalString config.services.ntp.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd.service || true"}
-        ${optionalString config.services.ntpd-rs.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd-rs.service || true"}
-        ${optionalString config.services.openntpd.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart openntpd.service || true"}
-        ${optionalString config.services.chrony.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart chronyd.service || true"}
+        ${lib.optionalString config.services.ntp.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd.service || true"}
+        ${lib.optionalString config.services.ntpd-rs.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd-rs.service || true"}
+        ${lib.optionalString config.services.openntpd.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart openntpd.service || true"}
+        ${lib.optionalString config.services.chrony.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart chronyd.service || true"}
       fi
     ''}
 
@@ -116,8 +113,8 @@ in
 
   options = {
 
-    networking.dhcpcd.enable = mkOption {
-      type = types.bool;
+    networking.dhcpcd.enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to enable dhcpcd for device configuration. This is mainly to
@@ -125,8 +122,8 @@ in
       '';
     };
 
-    networking.dhcpcd.persistent = mkOption {
-      type = types.bool;
+    networking.dhcpcd.persistent = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
           Whenever to leave interfaces configured on dhcpcd daemon
@@ -137,8 +134,8 @@ in
       '';
     };
 
-    networking.dhcpcd.denyInterfaces = mkOption {
-      type = types.listOf types.str;
+    networking.dhcpcd.denyInterfaces = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       description = ''
          Disable the DHCP client for any interface whose name matches
@@ -148,8 +145,8 @@ in
       '';
     };
 
-    networking.dhcpcd.allowInterfaces = mkOption {
-      type = types.nullOr (types.listOf types.str);
+    networking.dhcpcd.allowInterfaces = lib.mkOption {
+      type = lib.types.nullOr (lib.types.listOf lib.types.str);
       default = null;
       description = ''
          Enable the DHCP client for any interface whose name matches
@@ -159,16 +156,16 @@ in
       '';
     };
 
-    networking.dhcpcd.extraConfig = mkOption {
-      type = types.lines;
+    networking.dhcpcd.extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
          Literal string to append to the config file generated for dhcpcd.
       '';
     };
 
-    networking.dhcpcd.IPv6rs = mkOption {
-      type = types.nullOr types.bool;
+    networking.dhcpcd.IPv6rs = lib.mkOption {
+      type = lib.types.nullOr lib.types.bool;
       default = null;
       description = ''
         Force enable or disable solicitation and receipt of IPv6 Router Advertisements.
@@ -177,8 +174,8 @@ in
       '';
     };
 
-    networking.dhcpcd.runHook = mkOption {
-      type = types.lines;
+    networking.dhcpcd.runHook = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = "if [[ $reason =~ BOUND ]]; then echo $interface: Routers are $new_routers - were $old_routers; fi";
       description = ''
@@ -187,8 +184,8 @@ in
       '';
     };
 
-    networking.dhcpcd.wait = mkOption {
-      type = types.enum [ "background" "any" "ipv4" "ipv6" "both" "if-carrier-up" ];
+    networking.dhcpcd.wait = lib.mkOption {
+      type = lib.types.enum [ "background" "any" "ipv4" "ipv6" "both" "if-carrier-up" ];
       default = "any";
       description = ''
         This option specifies when the dhcpcd service will fork to background.
@@ -207,14 +204,14 @@ in
 
   ###### implementation
 
-  config = mkIf enableDHCP {
+  config = lib.mkIf enableDHCP {
 
     assertions = [ {
       # dhcpcd doesn't start properly with malloc ∉ [ libc scudo ]
       # see https://github.com/NixOS/nixpkgs/issues/151696
       assertion =
         dhcpcd.enablePrivSep
-          -> elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
+          -> lib.elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
       message = ''
         dhcpcd with privilege separation is incompatible with chosen system malloc.
           Currently only the `libc` and `scudo` allocators are known to work.
@@ -232,11 +229,11 @@ in
     in
       { description = "DHCP Client";
 
-        wantedBy = [ "multi-user.target" ] ++ optional (!hasDefaultGatewaySet) "network-online.target";
+        wantedBy = [ "multi-user.target" ] ++ lib.optional (!hasDefaultGatewaySet) "network-online.target";
         wants = [ "network.target" ];
         before = [ "network-online.target" ];
 
-        restartTriggers = optional (enableNTPService || cfg.runHook != "") [ exitHook ];
+        restartTriggers = lib.optional (enableNTPService || cfg.runHook != "") [ exitHook ];
 
         # Stopping dhcpcd during a reconfiguration is undesirable
         # because it brings down the network interfaces configured by
@@ -251,7 +248,7 @@ in
           { Type = "forking";
             PIDFile = "/run/dhcpcd/pid";
             RuntimeDirectory = "dhcpcd";
-            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
+            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
             ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
             Restart = "always";
           };
@@ -265,11 +262,11 @@ in
 
     environment.systemPackages = [ dhcpcd ];
 
-    environment.etc."dhcpcd.exit-hook" = mkIf (enableNTPService || cfg.runHook != "") {
+    environment.etc."dhcpcd.exit-hook" = lib.mkIf (enableNTPService || cfg.runHook != "") {
       source = exitHook;
     };
 
-    powerManagement.resumeCommands = mkIf config.systemd.services.dhcpcd.enable
+    powerManagement.resumeCommands = lib.mkIf config.systemd.services.dhcpcd.enable
       ''
         # Tell dhcpcd to rebind its interfaces if it's running.
         /run/current-system/systemd/bin/systemctl reload dhcpcd.service
