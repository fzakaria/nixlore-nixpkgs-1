From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] Update editorConfig redfish.nix
Date: Wed, 21 Aug 2024 12:50:14 +0000
Message-ID: <336321.patch.666500cbc93e@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/666500cbc93eab5090c878d61fbb6c04dada65d7
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/redfish.nix  | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
index 1bffae372ddb..f42b2d3c5e74 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
@@ -2,8 +2,6 @@
 
 let
   cfg = config.services.prometheus.exporters.redfish;
-
-
   inherit (lib)
     mkOption
     types
@@ -12,15 +10,12 @@ let
     concatStringsSep
     optionalAttrs
     ;
-
   settingsFormat = pkgs.formats.yaml {};
   configFile = settingsFormat.generate "redfish-config.yml" cfg.settings;
 in
 {
   port = 9610;
-
   extraOpts = {
-
     settings = mkOption {
       type = settingsFormat.type;
       default = {};
@@ -30,7 +25,7 @@ in
         for supported values.
       '';
     };
-    
+
     loglevel = mkOption {
       type = types.enum [ "debug" "info" "warn" "error" "fatal" ];
       default = "info";
@@ -56,7 +51,6 @@ in
     };
   };
 
-
   serviceOpts = {
     serviceConfig = {
       ExecStart = ''
