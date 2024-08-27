From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/53] nixos/services.powerdns-admin: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:20 +0000
Message-ID: <337799.patch.ed0f450663cc@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/ed0f450663cc843f5131afec5a2b87ad8f71eb7f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/powerdns-admin.nix      | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/powerdns-admin.nix b/nixos/modules/services/web-apps/powerdns-admin.nix
index 7c23cd10efad..5b45c74df424 100644
--- a/nixos/modules/services/web-apps/powerdns-admin.nix
+++ b/nixos/modules/services/web-apps/powerdns-admin.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.powerdns-admin;
 
@@ -14,23 +11,23 @@ let
     ''
       ${cfg.config}
     ''
-    + optionalString (cfg.secretKeyFile != null) ''
+    + lib.optionalString (cfg.secretKeyFile != null) ''
       with open('${cfg.secretKeyFile}') as file:
         SECRET_KEY = file.read()
     ''
-    + optionalString (cfg.saltFile != null) ''
+    + lib.optionalString (cfg.saltFile != null) ''
       with open('${cfg.saltFile}') as file:
         SALT = file.read()
     '';
 in
 {
   options.services.powerdns-admin = {
-    enable = mkEnableOption "the PowerDNS web interface";
+    enable = lib.mkEnableOption "the PowerDNS web interface";
 
-    extraArgs = mkOption {
-      type = types.listOf types.str;
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         [ "-b" "127.0.0.1:8000" ]
       '';
       description = ''
@@ -38,8 +35,8 @@ in
       '';
     };
 
-    config = mkOption {
-      type = types.str;
+    config = lib.mkOption {
+      type = lib.types.str;
       default = "";
       example = ''
         BIND_ADDRESS = '127.0.0.1'
@@ -53,8 +50,8 @@ in
       '';
     };
 
-    secretKeyFile = mkOption {
-      type = types.nullOr types.path;
+    secretKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       example = "/etc/powerdns-admin/secret";
       description = ''
         The secret used to create cookies.
@@ -63,8 +60,8 @@ in
       '';
     };
 
-    saltFile = mkOption {
-      type = types.nullOr types.path;
+    saltFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       example = "/etc/powerdns-admin/salt";
       description = ''
         The salt used for serialization.
@@ -74,7 +71,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.powerdns-admin = {
       description = "PowerDNS web interface";
       wantedBy = [ "multi-user.target" ];
@@ -83,7 +80,7 @@ in
       environment.FLASK_CONF = builtins.toFile "powerdns-admin-config.py" configText;
       environment.PYTHONPATH = pkgs.powerdns-admin.pythonPath;
       serviceConfig = {
-        ExecStart = "${pkgs.powerdns-admin}/bin/powerdns-admin --pid /run/powerdns-admin/pid ${escapeShellArgs cfg.extraArgs}";
+        ExecStart = "${pkgs.powerdns-admin}/bin/powerdns-admin --pid /run/powerdns-admin/pid ${lib.escapeShellArgs cfg.extraArgs}";
         # Set environment variables only for starting flask database upgrade
         ExecStartPre = "${pkgs.coreutils}/bin/env FLASK_APP=${pkgs.powerdns-admin}/share/powerdnsadmin/__init__.py SESSION_TYPE= ${pkgs.python3Packages.flask}/bin/flask db upgrade -d ${pkgs.powerdns-admin}/share/migrations";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
@@ -101,8 +98,8 @@ in
             "-/etc/hosts"
             "-/etc/localtime"
           ]
-          ++ (optional (cfg.secretKeyFile != null) cfg.secretKeyFile)
-          ++ (optional (cfg.saltFile != null) cfg.saltFile);
+          ++ (lib.optional (cfg.secretKeyFile != null) cfg.secretKeyFile)
+          ++ (lib.optional (cfg.saltFile != null) cfg.saltFile);
         # ProtectClock= adds DeviceAllow=char-rtc r
         DeviceAllow = "";
         # Implies ProtectSystem=strict, which re-mounts all paths
