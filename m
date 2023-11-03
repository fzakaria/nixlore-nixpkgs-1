From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/dae: optional create file in etc
Date: Fri, 03 Nov 2023 16:45:09 +0000
Message-ID: <265270.patch.98a1bbc10cd8@nixpkgs.nixlore.dev>
In-Reply-To: <265270@nixpkgs.nixlore.dev>
References: <265270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265270/commits/98a1bbc10cd82f165272eec3b70aa38f57773f57
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 133 +++++++++++-----------
 1 file changed, 68 insertions(+), 65 deletions(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index 5a866f13732e..1c2c16c5d290 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -97,77 +97,80 @@ in
   };
 
   config = lib.mkIf cfg.enable
-    {
-      environment.systemPackages = [ cfg.package ];
-      systemd.packages = [ cfg.package ];
-
-      environment.etc."dae/config.dae" = {
-        mode = "0400";
-        source = pkgs.writeText "config.dae" cfg.config;
-      };
-
-      networking = lib.mkIf cfg.openFirewall.enable {
-        firewall =
-          let portToOpen = cfg.openFirewall.port;
-          in
-          {
-            allowedTCPPorts = [ portToOpen ];
-            allowedUDPPorts = [ portToOpen ];
+    (lib.mkMerge [
+      (lib.mkIf (cfg.configFile == null)
+        {
+          environment.etc."dae/config.dae" = {
+            mode = "0400";
+            source = pkgs.writeText "config.dae" cfg.config;
           };
-      };
+        })
+      {
+        environment.systemPackages = [ cfg.package ];
+        systemd.packages = [ cfg.package ];
+
+        networking = lib.mkIf cfg.openFirewall.enable {
+          firewall =
+            let portToOpen = cfg.openFirewall.port;
+            in
+            {
+              allowedTCPPorts = [ portToOpen ];
+              allowedUDPPorts = [ portToOpen ];
+            };
+        };
 
-      systemd.services.dae =
-        let
-          daeBin = lib.getExe cfg.package;
+        systemd.services.dae =
+          let
+            daeBin = lib.getExe cfg.package;
 
-          TxChecksumIpGenericWorkaround = with lib;
-            (getExe pkgs.writeShellApplication {
-              name = "disable-tx-checksum-ip-generic";
-              text = with pkgs; ''
-                iface=$(${iproute2}/bin/ip route | ${lib.getExe gawk} '/default/ {print $5}')
-                ${lib.getExe ethtool} -K "$iface" tx-checksum-ip-generic off
-              '';
-            });
+            TxChecksumIpGenericWorkaround = with lib;
+              (getExe pkgs.writeShellApplication {
+                name = "disable-tx-checksum-ip-generic";
+                text = with pkgs; ''
+                  iface=$(${iproute2}/bin/ip route | ${lib.getExe gawk} '/default/ {print $5}')
+                  ${lib.getExe ethtool} -K "$iface" tx-checksum-ip-generic off
+                '';
+              });
 
-          configPath = if cfg.configFile != null then cfg.configFile else "/etc/dae/config.dae";
-        in
-        {
-          wantedBy = [ "multi-user.target" ];
-          reloadTriggers = [ configPath ];
-          serviceConfig = {
-            ExecStartPre = [ "" "${daeBin} validate -c ${configPath}" ]
-              ++ (with lib; optional cfg.disableTxChecksumIpGeneric TxChecksumIpGenericWorkaround);
-            ExecStart = [ "" "${daeBin} run --disable-timestamp -c ${configPath}" ];
-            Environment = "DAE_LOCATION_ASSET=${cfg.assetsPath}";
+            configPath = if cfg.configFile != null then cfg.configFile else "/etc/dae/config.dae";
+          in
+          {
+            wantedBy = [ "multi-user.target" ];
+            reloadTriggers = [ configPath ];
+            serviceConfig = {
+              ExecStartPre = [ "" "${daeBin} validate -c ${configPath}" ]
+                ++ (with lib; optional cfg.disableTxChecksumIpGeneric TxChecksumIpGenericWorkaround);
+              ExecStart = [ "" "${daeBin} run --disable-timestamp -c ${configPath}" ];
+              Environment = "DAE_LOCATION_ASSET=${cfg.assetsPath}";
+            };
           };
-        };
-
-      assertions = [
-        {
-          assertion = lib.pathExists (toString (genAssetsDrv cfg.assets) + "/share/v2ray");
-          message = ''
-            Packages in `assets` has no preset paths included.
-            Please set `assetsPath` instead.
-          '';
-        }
 
-        {
-          assertion = !((config.services.dae.config != null)
-            && (config.services.dae.configFile != null));
-          message = ''
-            Option `config` and `configFile` could not be set
-            at the same time.
-          '';
-        }
+        assertions = [
+          {
+            assertion = lib.pathExists (toString (genAssetsDrv cfg.assets) + "/share/v2ray");
+            message = ''
+              Packages in `assets` has no preset paths included.
+              Please set `assetsPath` instead.
+            '';
+          }
 
-        {
-          assertion = !((config.services.dae.config == null)
-            && (config.services.dae.configFile == null));
-          message = ''
-            Either `config` or `configFile` should be set.
-          '';
-        }
-      ];
-    };
+          {
+            assertion = !((config.services.dae.config != null)
+              && (config.services.dae.configFile != null));
+            message = ''
+              Option `config` and `configFile` could not be set
+              at the same time.
+            '';
+          }
 
+          {
+            assertion = !((config.services.dae.config == null)
+              && (config.services.dae.configFile == null));
+            message = ''
+              Either `config` or `configFile` should be set.
+            '';
+          }
+        ];
+      }
+    ]);
 }
