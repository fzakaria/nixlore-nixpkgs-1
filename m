From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/53] nixos/services.unit: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:56 +0000
Message-ID: <337799.patch.31c61bd2d0e9@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/31c61bd2d0e9390b4b29da50249bfa7184de9ba2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/unit/default.nix     | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
index 53c820e2947e..90530a641697 100644
--- a/nixos/modules/services/web-servers/unit/default.nix
+++ b/nixos/modules/services/web-servers/unit/default.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.unit;
 
@@ -16,30 +13,30 @@ in
 {
   options = {
     services.unit = {
-      enable = mkEnableOption "Unit App Server";
-      package = mkPackageOption pkgs "unit" { };
-      user = mkOption {
-        type = types.str;
+      enable = lib.mkEnableOption "Unit App Server";
+      package = lib.mkPackageOption pkgs "unit" { };
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "unit";
         description = "User account under which unit runs.";
       };
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "unit";
         description = "Group account under which unit runs.";
       };
-      stateDir = mkOption {
-        type = types.path;
+      stateDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/spool/unit";
         description = "Unit data directory.";
       };
-      logDir = mkOption {
-        type = types.path;
+      logDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/log/unit";
         description = "Unit log directory.";
       };
-      config = mkOption {
-        type = types.str;
+      config = lib.mkOption {
+        type = lib.types.str;
         default = ''
           {
             "listeners": {},
@@ -81,7 +78,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ cfg.package ];
 
@@ -148,14 +145,14 @@ in
       };
     };
 
-    users.users = optionalAttrs (cfg.user == "unit") {
+    users.users = lib.optionalAttrs (cfg.user == "unit") {
       unit = {
         group = cfg.group;
         isSystemUser = true;
       };
     };
 
-    users.groups = optionalAttrs (cfg.group == "unit") {
+    users.groups = lib.optionalAttrs (cfg.group == "unit") {
       unit = { };
     };
 
