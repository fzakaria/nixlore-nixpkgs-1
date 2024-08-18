From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Address review comments
Date: Sun, 18 Aug 2024 18:06:11 +0000
Message-ID: <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653/commits/a2c91ba68e7a6e54dd363a9b425463758d0bb033
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/lubelogger.nix  | 60 ++++++++++++-------
 1 file changed, 38 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
index 053399c5e134..b720f420235e 100644
--- a/nixos/modules/services/web-apps/lubelogger.nix
+++ b/nixos/modules/services/web-apps/lubelogger.nix
@@ -5,59 +5,75 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.lubelogger;
 in
 {
+  meta.maintainers = with lib.maintainers; [ lyndeno ];
+
   options = {
     services.lubelogger = {
-      enable = mkEnableOption "Lubelogger, a self-hosted, open-source, web-based vehicle maintenance and fuel milage tracker";
+      enable = lib.mkEnableOption "Lubelogger, a self-hosted, open-source, web-based vehicle maintenance and fuel milage tracker";
 
-      package = mkPackageOption pkgs "lubelogger" { };
+      package = lib.mkPackageOption pkgs "lubelogger" { };
 
-      dataDir = mkOption {
+      dataDir = lib.mkOption {
         description = "Path to Lubelogger config and metadata inside of /var/lib.";
         default = "lubelogger";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         description = "The TCP port Lubelogger will listen on.";
         default = 5000;
-        readOnly = true; # Lubelogger does not allow you to configure the port it runs on
-        type = types.port;
+        type = lib.types.port;
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         description = "User account under which Lubelogger runs.";
-        default = "audiobookshelf";
-        type = types.str;
+        default = "lubelogger";
+        type = lib.types.str;
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         description = "Group under which Lubelogger runs.";
         default = "lubelogger";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      openFirewall = mkOption {
+      openFirewall = lib.mkOption {
         description = "Open ports in the firewall for the Lubelogger web interface.";
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };
+        default = { };
+        example = {
+          LUBELOGGER_ALLOWED_FILE_EXTENSIONS = "";
+          LUBELOGGER_LOGO_URL = "";
+        };
+        description = ''
+          Additional configuration for LubeLogger, see
+          <https://docs.lubelogger.com/Environment%20Variables>
+          for supported values.
+        '';
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.lubelogger = {
-      description = "Lubeloger is a self-hosted vehicle maintenance and fuel mileage tracker";
+      description = "Lubelogger is a self-hosted vehicle maintenance and fuel mileage tracker";
 
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      environment.DOTNET_CONTENTROOT = "/var/lib/${cfg.dataDir}";
+      environment = {
+        DOTNET_CONTENTROOT = "/var/lib/${cfg.dataDir}";
+        Kestrel__Endpoints__Http__Url = "http://localhost:${cfg.port}";
+      } // cfg.settings;
 
       serviceConfig = {
         Type = "simple";
@@ -79,7 +95,7 @@ in
       };
     };
 
-    users.users = mkIf (cfg.user == "lubelogger") {
+    users.users = lib.mkIf (cfg.user == "lubelogger") {
       lubelogger = {
         isSystemUser = true;
         group = cfg.group;
@@ -87,8 +103,8 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "lubelogger") { lubelogger = { }; };
+    users.groups = lib.mkIf (cfg.group == "lubelogger") { lubelogger = { }; };
 
-    networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
   };
 }
