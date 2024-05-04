From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/consul: add options for registering services
Date: Sat, 04 May 2024 17:48:32 +0000
Message-ID: <309084.patch.c97130570c06@nixpkgs.nixlore.dev>
In-Reply-To: <309084@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084/commits/c97130570c068987dbd2106968b7527d3702d700
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 41 ++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 2d9b10514a72..f43b8e99d593 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -13,7 +13,14 @@ let
     };
   } // cfg.extraConfig;
 
+  jsonFormat = pkgs.formats.json { };
+  enabledServices = attrValues (filterAttrs (_: svc: svc.enable) cfg.services);
+  servicesCfg = jsonFormat.generate "consul-services.json" {
+    services = map (filterAttrs (k: _: k != "enable")) enabledServices;
+  };
+
   configFiles = [ "/etc/consul.json" "/etc/consul-addrs.json" ]
+    ++ (optional (enabledServices != [ ]) "/etc/consul-services.json")
     ++ cfg.extraConfigFiles;
 
   devices = attrValues (filterAttrs (_: i: i != null) cfg.interface);
@@ -147,6 +154,35 @@ in
         };
       };
 
+      services = mkOption {
+        description = "Services to automatically register with this consul agent.";
+        default = { };
+        type = types.attrsOf (types.submodule ({ name, ... }: {
+          freeformType = jsonFormat.type;
+
+          options = {
+            enable = mkOption {
+              description = "Whether to register this service. Can be set to `false` to stop registering a service without removing it from your config.";
+              default = true;
+              type = types.bool;
+            };
+
+            id = mkOption {
+              description = "ID for this instance of the service.";
+              default = "${name}:${config.networking.hostName}";
+              defaultText = literalExpression ''"''${name}:''${config.networking.hostName}"'';
+              type = types.str;
+            };
+
+            name = mkOption {
+              description = "The name of the service to register.";
+              default = name;
+              type = types.str;
+            };
+          };
+        }));
+      };
+
     };
 
   };
@@ -247,6 +283,11 @@ in
       services.consul.forceAddrFamily = "ipv4";
     })
 
+    (mkIf (enabledServices != [ ]) {
+      environment.etc."consul-services.json".source = servicesCfg;
+      systemd.services.consul.reloadTriggers = [ servicesCfg ];
+    })
+
     (mkIf (cfg.alerts.enable) {
       systemd.services.consul-alerts = {
         wantedBy = [ "multi-user.target" ];
