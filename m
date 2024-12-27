From: "geodic" <geodic.github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/networking: make setting up dhcpcd with networkmanager more straightforward
Date: Fri, 27 Dec 2024 15:53:07 +0000
Message-ID: <368571.patch.b1f2d00bd0ca@nixpkgs.nixlore.dev>
In-Reply-To: <368571@nixpkgs.nixlore.dev>
References: <368571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368571/commits/b1f2d00bd0cae270387bde80c82b05aa533fbbf4
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix  | 252 +++++++++---------
 .../services/networking/networkmanager.nix    |   4 +
 2 files changed, 134 insertions(+), 122 deletions(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index d91fe5b145f5..fab50f4a1626 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -126,7 +126,8 @@ in
 
     networking.dhcpcd.enable = lib.mkOption {
       type = lib.types.bool;
-      default = true;
+      default = config.networking.useDHCP;
+      defaultText = lib.literalExpression "config.networking.useDHCP";
       description = ''
         Whether to enable dhcpcd for device configuration. This is mainly to
         explicitly disable dhcpcd (for example when using networkd).
@@ -234,134 +235,141 @@ in
 
   ###### implementation
 
-  config = lib.mkIf enableDHCP {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
 
-    systemd.services.dhcpcd =
-      let
-        cfgN = config.networking;
-        hasDefaultGatewaySet =
-          (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
-          && (!cfgN.enableIPv6 || (cfgN.defaultGateway6 != null && cfgN.defaultGateway6.address != ""));
-      in
-      {
-        description = "DHCP Client";
-
-        wantedBy = [ "multi-user.target" ] ++ lib.optional (!hasDefaultGatewaySet) "network-online.target";
-        wants = [
-          "network.target"
-          "resolvconf.service"
-        ];
-        after = [ "resolvconf.service" ];
-        before = [ "network-online.target" ];
-
-        restartTriggers = [ cfg.runHook ];
-
-        # Stopping dhcpcd during a reconfiguration is undesirable
-        # because it brings down the network interfaces configured by
-        # dhcpcd.  So do a "systemctl restart" instead.
-        stopIfChanged = false;
-
-        path = [
-          dhcpcd
-          pkgs.nettools
-          config.networking.resolvconf.package
-        ];
-
-        unitConfig.ConditionCapability = "CAP_NET_ADMIN";
-
-        serviceConfig = {
-          Type = "forking";
-          PIDFile = "/run/dhcpcd/pid";
-          SupplementaryGroups = lib.optional useResolvConf "resolvconf";
-          User = "dhcpcd";
-          Group = "dhcpcd";
-          StateDirectory = "dhcpcd";
-          RuntimeDirectory = "dhcpcd";
-
-          ExecStartPre = "+${pkgs.writeShellScript "migrate-dhcpcd" ''
-            # migrate from old database directory
-            if test -f /var/db/dhcpcd/duid; then
-              echo 'migrating DHCP leases from /var/db/dhcpcd to /var/lib/dhcpcd ...'
-              mv /var/db/dhcpcd/* -t /var/lib/dhcpcd
-              chown dhcpcd:dhcpcd /var/lib/dhcpcd/*
-              rmdir /var/db/dhcpcd || true
-              echo done
-            fi
-          ''}";
-
-          ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
-          ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
-          Restart = "always";
-          AmbientCapabilities = [
-            "CAP_NET_ADMIN"
-            "CAP_NET_RAW"
-            "CAP_NET_BIND_SERVICE"
-          ];
-          ReadWritePaths =
-            [ "/proc/sys/net/ipv4" ]
-            ++ lib.optional cfgN.enableIPv6 "/proc/sys/net/ipv6"
-            ++ lib.optionals useResolvConf (
-              [ "/run/resolvconf" ] ++ config.networking.resolvconf.subscriberFiles
-            );
-          DeviceAllow = "";
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          NoNewPrivileges = lib.mkDefault true; # may be disabled for sudo in runHook
-          PrivateDevices = true;
-          PrivateMounts = true;
-          PrivateTmp = true;
-          PrivateUsers = false;
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHome = "tmpfs"; # allow exceptions to be added to ReadOnlyPaths, etc.
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          ProtectSystem = "strict";
-          RemoveIPC = true;
-          RestrictAddressFamilies = [
-            "AF_UNIX"
-            "AF_INET"
-            "AF_INET6"
-            "AF_NETLINK"
-            "AF_PACKET"
+      environment.etc."dhcpcd.conf".source = dhcpcdConf;
+
+      environment.systemPackages = [ dhcpcd ];
+
+    })
+    (lib.mkIf enableDHCP {
+
+      systemd.services.dhcpcd =
+        let
+          cfgN = config.networking;
+          hasDefaultGatewaySet =
+            (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
+            && (!cfgN.enableIPv6 || (cfgN.defaultGateway6 != null && cfgN.defaultGateway6.address != ""));
+        in
+        {
+          description = "DHCP Client";
+
+          wantedBy = [ "multi-user.target" ] ++ lib.optional (!hasDefaultGatewaySet) "network-online.target";
+          wants = [
+            "network.target"
+            "resolvconf.service"
           ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          SystemCallFilter = [
-            "@system-service"
-            "~@aio"
-            "~@chown"
-            "~@keyring"
-            "~@memlock"
+          after = [ "resolvconf.service" ];
+          before = [ "network-online.target" ];
+
+          restartTriggers = [ cfg.runHook ];
+
+          # Stopping dhcpcd during a reconfiguration is undesirable
+          # because it brings down the network interfaces configured by
+          # dhcpcd.  So do a "systemctl restart" instead.
+          stopIfChanged = false;
+
+          path = [
+            dhcpcd
+            pkgs.nettools
+            config.networking.resolvconf.package
           ];
-          SystemCallArchitectures = "native";
-          UMask = "0027";
-        };
-      };
 
-    # Note: the service could run with `DynamicUser`, however that makes
-    # impossible (for no good reason, see systemd issue #20495) to disable
-    # `NoNewPrivileges` or `ProtectHome`, which users may want to in order
-    # to run certain scripts in `networking.dhcpcd.runHook`.
-    users.users.dhcpcd = {
-      isSystemUser = true;
-      group = "dhcpcd";
-    };
-    users.groups.dhcpcd = { };
+          unitConfig.ConditionCapability = "CAP_NET_ADMIN";
+
+          serviceConfig = {
+            Type = "forking";
+            PIDFile = "/run/dhcpcd/pid";
+            SupplementaryGroups = lib.optional useResolvConf "resolvconf";
+            User = "dhcpcd";
+            Group = "dhcpcd";
+            StateDirectory = "dhcpcd";
+            RuntimeDirectory = "dhcpcd";
+
+            ExecStartPre = "+${pkgs.writeShellScript "migrate-dhcpcd" ''
+              # migrate from old database directory
+              if test -f /var/db/dhcpcd/duid; then
+                echo 'migrating DHCP leases from /var/db/dhcpcd to /var/lib/dhcpcd ...'
+                mv /var/db/dhcpcd/* -t /var/lib/dhcpcd
+                chown dhcpcd:dhcpcd /var/lib/dhcpcd/*
+                rmdir /var/db/dhcpcd || true
+                echo done
+              fi
+            ''}";
+
+            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
+            ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
+            Restart = "always";
+            AmbientCapabilities = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_RAW"
+              "CAP_NET_BIND_SERVICE"
+            ];
+            ReadWritePaths =
+              [ "/proc/sys/net/ipv4" ]
+              ++ lib.optional cfgN.enableIPv6 "/proc/sys/net/ipv6"
+              ++ lib.optionals useResolvConf (
+                [ "/run/resolvconf" ] ++ config.networking.resolvconf.subscriberFiles
+              );
+            DeviceAllow = "";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = lib.mkDefault true; # may be disabled for sudo in runHook
+            PrivateDevices = true;
+            PrivateMounts = true;
+            PrivateTmp = true;
+            PrivateUsers = false;
+            ProtectClock = true;
+            ProtectControlGroups = true;
+            ProtectHome = "tmpfs"; # allow exceptions to be added to ReadOnlyPaths, etc.
+            ProtectHostname = true;
+            ProtectKernelLogs = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectProc = "invisible";
+            ProtectSystem = "strict";
+            RemoveIPC = true;
+            RestrictAddressFamilies = [
+              "AF_UNIX"
+              "AF_INET"
+              "AF_INET6"
+              "AF_NETLINK"
+              "AF_PACKET"
+            ];
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            SystemCallFilter = [
+              "@system-service"
+              "~@aio"
+              "~@chown"
+              "~@keyring"
+              "~@memlock"
+            ];
+            SystemCallArchitectures = "native";
+            UMask = "0027";
+          };
+        };
 
-    environment.systemPackages = [ dhcpcd ];
+      # Note: the service could run with `DynamicUser`, however that makes
+      # impossible (for no good reason, see systemd issue #20495) to disable
+      # `NoNewPrivileges` or `ProtectHome`, which users may want to in order
+      # to run certain scripts in `networking.dhcpcd.runHook`.
+      users.users.dhcpcd = {
+        isSystemUser = true;
+        group = "dhcpcd";
+      };
+      users.groups.dhcpcd = { };
 
-    environment.etc."dhcpcd.exit-hook".text = cfg.runHook;
+      environment.etc."dhcpcd.exit-hook".text = cfg.runHook;
 
-    powerManagement.resumeCommands = lib.mkIf config.systemd.services.dhcpcd.enable ''
-      # Tell dhcpcd to rebind its interfaces if it's running.
-      /run/current-system/systemd/bin/systemctl reload dhcpcd.service
-    '';
+      powerManagement.resumeCommands = lib.mkIf config.systemd.services.dhcpcd.enable ''
+        # Tell dhcpcd to rebind its interfaces if it's running.
+        /run/current-system/systemd/bin/systemctl reload dhcpcd.service
+      '';
 
-  };
+    })
+  ];
 
 }
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index caa7b0fffffd..17ea3313c08e 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -660,6 +660,10 @@ in
         useDHCP = false;
       })
 
+      (mkIf (cfg.dhcp == "dhcpcd") {
+        dhcpcd.enable = true;
+      })
+
       {
         networkmanager.plugins = with pkgs; [
           networkmanager-fortisslvpn
