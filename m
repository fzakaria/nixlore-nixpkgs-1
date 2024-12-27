From: "geodic" <geodic.github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/networking: format files
Date: Fri, 27 Dec 2024 15:53:06 +0000
Message-ID: <368571.patch.fc970c8c74ae@nixpkgs.nixlore.dev>
In-Reply-To: <368571@nixpkgs.nixlore.dev>
References: <368571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368571/commits/fc970c8c74ae0e6d8e17a3c1789ffb1900475afa
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 349 +++++++++++--------
 1 file changed, 204 insertions(+), 145 deletions(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 310a1f3d1c55..d91fe5b145f5 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
 
   dhcpcd = if !config.boot.isContainer then pkgs.dhcpcd else pkgs.dhcpcd.override { udev = null; };
@@ -7,86 +12,109 @@ let
 
   interfaces = lib.attrValues config.networking.interfaces;
 
-  enableDHCP = config.networking.dhcpcd.enable &&
-        (config.networking.useDHCP || lib.any (i: i.useDHCP == true) interfaces);
+  enableDHCP =
+    config.networking.dhcpcd.enable
+    && (config.networking.useDHCP || lib.any (i: i.useDHCP == true) interfaces);
 
   useResolvConf = config.networking.resolvconf.enable;
 
   # Don't start dhcpcd on explicitly configured interfaces or on
   # interfaces that are part of a bridge, bond or sit device.
   ignoredInterfaces =
-    map (i: i.name) (lib.filter (i: if i.useDHCP != null then !i.useDHCP else i.ipv4.addresses != [ ]) interfaces)
+    map (i: i.name) (
+      lib.filter (i: if i.useDHCP != null then !i.useDHCP else i.ipv4.addresses != [ ]) interfaces
+    )
     ++ lib.mapAttrsToList (i: _: i) config.networking.sits
     ++ lib.concatLists (lib.attrValues (lib.mapAttrs (n: v: v.interfaces) config.networking.bridges))
-    ++ lib.flatten (lib.concatMap (i: lib.attrNames (lib.filterAttrs (_: config: config.type != "internal") i.interfaces)) (lib.attrValues config.networking.vswitches))
+    ++ lib.flatten (
+      lib.concatMap (
+        i: lib.attrNames (lib.filterAttrs (_: config: config.type != "internal") i.interfaces)
+      ) (lib.attrValues config.networking.vswitches)
+    )
     ++ lib.concatLists (lib.attrValues (lib.mapAttrs (n: v: v.interfaces) config.networking.bonds))
     ++ config.networking.dhcpcd.denyInterfaces;
 
-  arrayAppendOrNull = a1: a2: if a1 == null && a2 == null then null
-    else if a1 == null then a2 else if a2 == null then a1
-      else a1 ++ a2;
+  arrayAppendOrNull =
+    a1: a2:
+    if a1 == null && a2 == null then
+      null
+    else if a1 == null then
+      a2
+    else if a2 == null then
+      a1
+    else
+      a1 ++ a2;
 
   # If dhcp is disabled but explicit interfaces are enabled,
   # we need to provide dhcp just for those interfaces.
-  allowInterfaces = arrayAppendOrNull cfg.allowInterfaces
-    (if !config.networking.useDHCP && enableDHCP then
-      map (i: i.name) (lib.filter (i: i.useDHCP == true) interfaces) else null);
+  allowInterfaces = arrayAppendOrNull cfg.allowInterfaces (
+    if !config.networking.useDHCP && enableDHCP then
+      map (i: i.name) (lib.filter (i: i.useDHCP == true) interfaces)
+    else
+      null
+  );
 
   staticIPv6Addresses = map (i: i.name) (lib.filter (i: i.ipv6.addresses != [ ]) interfaces);
 
-  noIPv6rs = lib.concatStringsSep "\n" (map (name: ''
-    interface ${name}
-    noipv6rs
-  '') staticIPv6Addresses);
+  noIPv6rs = lib.concatStringsSep "\n" (
+    map (name: ''
+      interface ${name}
+      noipv6rs
+    '') staticIPv6Addresses
+  );
 
   # Config file adapted from the one that ships with dhcpcd.
-  dhcpcdConf = pkgs.writeText "dhcpcd.conf"
-    ''
-      # Inform the DHCP server of our hostname for DDNS.
-      hostname
+  dhcpcdConf = pkgs.writeText "dhcpcd.conf" ''
+    # Inform the DHCP server of our hostname for DDNS.
+    hostname
 
-      # A list of options to request from the DHCP server.
-      option domain_name_servers, domain_name, domain_search, host_name
-      option classless_static_routes, ntp_servers, interface_mtu
+    # A list of options to request from the DHCP server.
+    option domain_name_servers, domain_name, domain_search, host_name
+    option classless_static_routes, ntp_servers, interface_mtu
 
-      # A ServerID is required by RFC2131.
-      # Commented out because of many non-compliant DHCP servers in the wild :(
-      #require dhcp_server_identifier
+    # A ServerID is required by RFC2131.
+    # Commented out because of many non-compliant DHCP servers in the wild :(
+    #require dhcp_server_identifier
 
-      # A hook script is provided to lookup the hostname if not set by
-      # the DHCP server, but it should not be run by default.
-      nohook lookup-hostname
+    # A hook script is provided to lookup the hostname if not set by
+    # the DHCP server, but it should not be run by default.
+    nohook lookup-hostname
 
-      # Ignore peth* devices; on Xen, they're renamed physical
-      # Ethernet cards used for bridging.  Likewise for vif* and tap*
-      # (Xen) and virbr* and vnet* (libvirt).
-      denyinterfaces ${toString ignoredInterfaces} lo peth* vif* tap* tun* virbr* vnet* vboxnet* sit*
+    # Ignore peth* devices; on Xen, they're renamed physical
+    # Ethernet cards used for bridging.  Likewise for vif* and tap*
+    # (Xen) and virbr* and vnet* (libvirt).
+    denyinterfaces ${toString ignoredInterfaces} lo peth* vif* tap* tun* virbr* vnet* vboxnet* sit*
 
-      # Use the list of allowed interfaces if specified
-      ${lib.optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
+    # Use the list of allowed interfaces if specified
+    ${lib.optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
 
-      # Immediately fork to background if specified, otherwise wait for IP address to be assigned
-      ${{
+    # Immediately fork to background if specified, otherwise wait for IP address to be assigned
+    ${
+      {
         background = "background";
         any = "waitip";
         ipv4 = "waitip 4";
         ipv6 = "waitip 6";
         both = "waitip 4\nwaitip 6";
         if-carrier-up = "";
-      }.${cfg.wait}}
+      }
+      .${cfg.wait}
+    }
 
-      ${lib.optionalString (config.networking.enableIPv6 == false) ''
-        # Don't solicit or accept IPv6 Router Advertisements and DHCPv6 if disabled IPv6
-        noipv6
-      ''}
+    ${lib.optionalString (config.networking.enableIPv6 == false) ''
+      # Don't solicit or accept IPv6 Router Advertisements and DHCPv6 if disabled IPv6
+      noipv6
+    ''}
 
-      ${lib.optionalString (config.networking.enableIPv6 && cfg.IPv6rs == null && staticIPv6Addresses != [ ]) noIPv6rs}
-      ${lib.optionalString (config.networking.enableIPv6 && cfg.IPv6rs == false) ''
-        noipv6rs
-      ''}
+    ${lib.optionalString (
+      config.networking.enableIPv6 && cfg.IPv6rs == null && staticIPv6Addresses != [ ]
+    ) noIPv6rs}
+    ${lib.optionalString (config.networking.enableIPv6 && cfg.IPv6rs == false) ''
+      noipv6rs
+    ''}
 
-      ${cfg.extraConfig}
-    '';
+    ${cfg.extraConfig}
+  '';
 
 in
 
@@ -109,22 +137,22 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-          Whenever to leave interfaces configured on dhcpcd daemon
-          shutdown. Set to true if you have your root or store mounted
-          over the network or this machine accepts SSH connections
-          through DHCP interfaces and clients should be notified when
-          it shuts down.
+        Whenever to leave interfaces configured on dhcpcd daemon
+        shutdown. Set to true if you have your root or store mounted
+        over the network or this machine accepts SSH connections
+        through DHCP interfaces and clients should be notified when
+        it shuts down.
       '';
     };
 
     networking.dhcpcd.denyInterfaces = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [];
+      default = [ ];
       description = ''
-         Disable the DHCP client for any interface whose name matches
-         any of the shell glob patterns in this list. The purpose of
-         this option is to blacklist virtual interfaces such as those
-         created by Xen, libvirt, LXC, etc.
+        Disable the DHCP client for any interface whose name matches
+        any of the shell glob patterns in this list. The purpose of
+        this option is to blacklist virtual interfaces such as those
+        created by Xen, libvirt, LXC, etc.
       '';
     };
 
@@ -132,10 +160,10 @@ in
       type = lib.types.nullOr (lib.types.listOf lib.types.str);
       default = null;
       description = ''
-         Enable the DHCP client for any interface whose name matches
-         any of the shell glob patterns in this list. Any interface not
-         explicitly matched by this pattern will be denied. This pattern only
-         applies when non-null.
+        Enable the DHCP client for any interface whose name matches
+        any of the shell glob patterns in this list. Any interface not
+        explicitly matched by this pattern will be denied. This pattern only
+        applies when non-null.
       '';
     };
 
@@ -143,7 +171,7 @@ in
       type = lib.types.lines;
       default = "";
       description = ''
-         Literal string to append to the config file generated for dhcpcd.
+        Literal string to append to the config file generated for dhcpcd.
       '';
     };
 
@@ -162,26 +190,33 @@ in
       default = "";
       example = "if [[ $reason =~ BOUND ]]; then echo $interface: Routers are $new_routers - were $old_routers; fi";
       description = ''
-         Shell code that will be run after all other hooks. See
-         `man dhcpcd-run-hooks` for details on what is possible.
+        Shell code that will be run after all other hooks. See
+        `man dhcpcd-run-hooks` for details on what is possible.
 
-         ::: {.note}
-         To use sudo or similar tools in your script you may have to set:
+        ::: {.note}
+        To use sudo or similar tools in your script you may have to set:
 
-             systemd.services.dhcpcd.serviceConfig.NoNewPrivileges = false;
+            systemd.services.dhcpcd.serviceConfig.NoNewPrivileges = false;
 
-         In addition, as most of the filesystem is inaccessible to dhcpcd
-         by default, you may want to define some exceptions, e.g.
+        In addition, as most of the filesystem is inaccessible to dhcpcd
+        by default, you may want to define some exceptions, e.g.
 
-             systemd.services.dhcpcd.serviceConfig.ReadOnlyPaths = [
-               "/run/user/1000/bus"  # to send desktop notifications
-             ];
-         :::
+            systemd.services.dhcpcd.serviceConfig.ReadOnlyPaths = [
+              "/run/user/1000/bus"  # to send desktop notifications
+            ];
+        :::
       '';
     };
 
     networking.dhcpcd.wait = lib.mkOption {
-      type = lib.types.enum [ "background" "any" "ipv4" "ipv6" "both" "if-carrier-up" ];
+      type = lib.types.enum [
+        "background"
+        "any"
+        "ipv4"
+        "ipv6"
+        "both"
+        "if-carrier-up"
+      ];
       default = "any";
       description = ''
         This option specifies when the dhcpcd service will fork to background.
@@ -197,20 +232,25 @@ in
 
   };
 
-
   ###### implementation
 
   config = lib.mkIf enableDHCP {
 
-    systemd.services.dhcpcd = let
-      cfgN = config.networking;
-      hasDefaultGatewaySet = (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
-                          && (!cfgN.enableIPv6 || (cfgN.defaultGateway6 != null && cfgN.defaultGateway6.address != ""));
-    in
-      { description = "DHCP Client";
+    systemd.services.dhcpcd =
+      let
+        cfgN = config.networking;
+        hasDefaultGatewaySet =
+          (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
+          && (!cfgN.enableIPv6 || (cfgN.defaultGateway6 != null && cfgN.defaultGateway6.address != ""));
+      in
+      {
+        description = "DHCP Client";
 
         wantedBy = [ "multi-user.target" ] ++ lib.optional (!hasDefaultGatewaySet) "network-online.target";
-        wants = [ "network.target"  "resolvconf.service" ];
+        wants = [
+          "network.target"
+          "resolvconf.service"
+        ];
         after = [ "resolvconf.service" ];
         before = [ "network-online.target" ];
 
@@ -221,66 +261,86 @@ in
         # dhcpcd.  So do a "systemctl restart" instead.
         stopIfChanged = false;
 
-        path = [ dhcpcd pkgs.nettools config.networking.resolvconf.package ];
+        path = [
+          dhcpcd
+          pkgs.nettools
+          config.networking.resolvconf.package
+        ];
 
         unitConfig.ConditionCapability = "CAP_NET_ADMIN";
 
-        serviceConfig =
-          { Type = "forking";
-            PIDFile = "/run/dhcpcd/pid";
-            SupplementaryGroups = lib.optional useResolvConf "resolvconf";
-            User = "dhcpcd";
-            Group = "dhcpcd";
-            StateDirectory = "dhcpcd";
-            RuntimeDirectory = "dhcpcd";
-
-            ExecStartPre = "+${pkgs.writeShellScript "migrate-dhcpcd" ''
-              # migrate from old database directory
-              if test -f /var/db/dhcpcd/duid; then
-                echo 'migrating DHCP leases from /var/db/dhcpcd to /var/lib/dhcpcd ...'
-                mv /var/db/dhcpcd/* -t /var/lib/dhcpcd
-                chown dhcpcd:dhcpcd /var/lib/dhcpcd/*
-                rmdir /var/db/dhcpcd || true
-                echo done
-              fi
-            ''}";
-
-            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
-            ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
-            Restart = "always";
-            AmbientCapabilities = [ "CAP_NET_ADMIN" "CAP_NET_RAW" "CAP_NET_BIND_SERVICE" ];
-            ReadWritePaths = [ "/proc/sys/net/ipv4" ]
-              ++ lib.optional cfgN.enableIPv6 "/proc/sys/net/ipv6"
-              ++ lib.optionals useResolvConf ([ "/run/resolvconf" ] ++ config.networking.resolvconf.subscriberFiles);
-            DeviceAllow = "";
-            LockPersonality = true;
-            MemoryDenyWriteExecute = true;
-            NoNewPrivileges = lib.mkDefault true;  # may be disabled for sudo in runHook
-            PrivateDevices = true;
-            PrivateMounts = true;
-            PrivateTmp = true;
-            PrivateUsers = false;
-            ProtectClock = true;
-            ProtectControlGroups = true;
-            ProtectHome = "tmpfs";  # allow exceptions to be added to ReadOnlyPaths, etc.
-            ProtectHostname = true;
-            ProtectKernelLogs = true;
-            ProtectKernelModules = true;
-            ProtectKernelTunables = true;
-            ProtectProc = "invisible";
-            ProtectSystem = "strict";
-            RemoveIPC = true;
-            RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" "AF_PACKET" ];
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            SystemCallFilter = [
-              "@system-service"
-              "~@aio" "~@chown" "~@keyring" "~@memlock"
-            ];
-            SystemCallArchitectures = "native";
-            UMask = "0027";
-          };
+        serviceConfig = {
+          Type = "forking";
+          PIDFile = "/run/dhcpcd/pid";
+          SupplementaryGroups = lib.optional useResolvConf "resolvconf";
+          User = "dhcpcd";
+          Group = "dhcpcd";
+          StateDirectory = "dhcpcd";
+          RuntimeDirectory = "dhcpcd";
+
+          ExecStartPre = "+${pkgs.writeShellScript "migrate-dhcpcd" ''
+            # migrate from old database directory
+            if test -f /var/db/dhcpcd/duid; then
+              echo 'migrating DHCP leases from /var/db/dhcpcd to /var/lib/dhcpcd ...'
+              mv /var/db/dhcpcd/* -t /var/lib/dhcpcd
+              chown dhcpcd:dhcpcd /var/lib/dhcpcd/*
+              rmdir /var/db/dhcpcd || true
+              echo done
+            fi
+          ''}";
+
+          ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
+          ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
+          Restart = "always";
+          AmbientCapabilities = [
+            "CAP_NET_ADMIN"
+            "CAP_NET_RAW"
+            "CAP_NET_BIND_SERVICE"
+          ];
+          ReadWritePaths =
+            [ "/proc/sys/net/ipv4" ]
+            ++ lib.optional cfgN.enableIPv6 "/proc/sys/net/ipv6"
+            ++ lib.optionals useResolvConf (
+              [ "/run/resolvconf" ] ++ config.networking.resolvconf.subscriberFiles
+            );
+          DeviceAllow = "";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = lib.mkDefault true; # may be disabled for sudo in runHook
+          PrivateDevices = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          PrivateUsers = false;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = "tmpfs"; # allow exceptions to be added to ReadOnlyPaths, etc.
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_PACKET"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallFilter = [
+            "@system-service"
+            "~@aio"
+            "~@chown"
+            "~@keyring"
+            "~@memlock"
+          ];
+          SystemCallArchitectures = "native";
+          UMask = "0027";
+        };
       };
 
     # Note: the service could run with `DynamicUser`, however that makes
@@ -291,17 +351,16 @@ in
       isSystemUser = true;
       group = "dhcpcd";
     };
-    users.groups.dhcpcd = {};
+    users.groups.dhcpcd = { };
 
     environment.systemPackages = [ dhcpcd ];
 
     environment.etc."dhcpcd.exit-hook".text = cfg.runHook;
 
-    powerManagement.resumeCommands = lib.mkIf config.systemd.services.dhcpcd.enable
-      ''
-        # Tell dhcpcd to rebind its interfaces if it's running.
-        /run/current-system/systemd/bin/systemctl reload dhcpcd.service
-      '';
+    powerManagement.resumeCommands = lib.mkIf config.systemd.services.dhcpcd.enable ''
+      # Tell dhcpcd to rebind its interfaces if it's running.
+      /run/current-system/systemd/bin/systemctl reload dhcpcd.service
+    '';
 
   };
 
