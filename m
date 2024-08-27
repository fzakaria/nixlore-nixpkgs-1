From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/56] nixos/services.xandikos: fmt
Date: Tue, 27 Aug 2024 19:58:56 +0000
Message-ID: <337780.patch.0aa644b17489@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/0aa644b17489162d50b7e844e6cd502ad47583af
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/xandikos.nix  | 98 ++++++++++---------
 1 file changed, 50 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index cf0ed5c9fb9f..46e165cffe99 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -84,58 +84,60 @@ in
 
   };
 
-  config = lib.mkIf cfg.enable (lib.mkMerge [
-    {
-      meta.maintainers = with lib.maintainers; [ _0x4A6F ];
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
-      systemd.services.xandikos = {
-        description = "A Simple Calendar and Contact Server";
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
+        systemd.services.xandikos = {
+          description = "A Simple Calendar and Contact Server";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
 
-        serviceConfig = {
-          User = "xandikos";
-          Group = "xandikos";
-          DynamicUser = "yes";
-          RuntimeDirectory = "xandikos";
-          StateDirectory = "xandikos";
-          StateDirectoryMode = "0700";
-          PrivateDevices = true;
-          # Sandboxing
-          CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          PrivateTmp = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectControlGroups = true;
-          RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_PACKET AF_NETLINK";
-          RestrictNamespaces = true;
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          ExecStart = ''
-            ${cfg.package}/bin/xandikos \
-              --directory /var/lib/xandikos \
-              --listen-address ${cfg.address} \
-              --port ${toString cfg.port} \
-              --route-prefix ${cfg.routePrefix} \
-              ${lib.concatStringsSep " " cfg.extraOptions}
-          '';
+          serviceConfig = {
+            User = "xandikos";
+            Group = "xandikos";
+            DynamicUser = "yes";
+            RuntimeDirectory = "xandikos";
+            StateDirectory = "xandikos";
+            StateDirectoryMode = "0700";
+            PrivateDevices = true;
+            # Sandboxing
+            CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_PACKET AF_NETLINK";
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            ExecStart = ''
+              ${cfg.package}/bin/xandikos \
+                --directory /var/lib/xandikos \
+                --listen-address ${cfg.address} \
+                --port ${toString cfg.port} \
+                --route-prefix ${cfg.routePrefix} \
+                ${lib.concatStringsSep " " cfg.extraOptions}
+            '';
+          };
         };
-      };
-    }
+      }
 
-    (lib.mkIf cfg.nginx.enable {
-      services.nginx = {
-        enable = true;
-        virtualHosts."${cfg.nginx.hostName}" = {
-          locations."/" = {
-            proxyPass = "http://${cfg.address}:${toString cfg.port}/";
+      (lib.mkIf cfg.nginx.enable {
+        services.nginx = {
+          enable = true;
+          virtualHosts."${cfg.nginx.hostName}" = {
+            locations."/" = {
+              proxyPass = "http://${cfg.address}:${toString cfg.port}/";
+            };
           };
         };
-      };
-    })
-  ]);
+      })
+    ]
+  );
 }
