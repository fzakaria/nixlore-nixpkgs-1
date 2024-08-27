From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] nixos/services.mattermost: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:11 +0000
Message-ID: <337799.patch.fbf818c416be@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/fbf818c416beefa5a56f3eaa8e512cee1bcf3484
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/mattermost.nix  | 109 +++++++++---------
 1 file changed, 53 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 4f12774327f2..4fd002edb6a0 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -4,9 +4,6 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.mattermost;
@@ -24,14 +21,14 @@ let
       useSudo ? true,
     }:
     ''
-      if ! test -e ${escapeShellArg "${statePath}/.db-created"}; then
-        ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
+      if ! test -e ${lib.escapeShellArg "${statePath}/.db-created"}; then
+        ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${lib.escapeShellArg config.services.postgresql.superUser} \\"}
           ${postgresPackage}/bin/psql postgres -c \
             "CREATE ROLE ${localDatabaseUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${localDatabasePassword}'"
-        ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
+        ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${lib.escapeShellArg config.services.postgresql.superUser} \\"}
           ${postgresPackage}/bin/createdb \
-            --owner ${escapeShellArg localDatabaseUser} ${escapeShellArg localDatabaseName}
-        touch ${escapeShellArg "${statePath}/.db-created"}
+            --owner ${lib.escapeShellArg localDatabaseUser} ${lib.escapeShellArg localDatabaseName}
+        touch ${lib.escapeShellArg "${statePath}/.db-created"}
       fi
     '';
 
@@ -88,7 +85,7 @@ let
         preferLocalBuild = true;
       };
 
-  mattermostConfWithoutPlugins = recursiveUpdate {
+  mattermostConfWithoutPlugins = lib.recursiveUpdate {
     ServiceSettings.SiteURL = cfg.siteUrl;
     ServiceSettings.ListenAddress = cfg.listenAddress;
     TeamSettings.SiteName = cfg.siteName;
@@ -98,7 +95,7 @@ let
     PluginSettings.ClientDirectory = "${cfg.statePath}/plugins/client";
   } cfg.extraConfig;
 
-  mattermostConf = recursiveUpdate mattermostConfWithoutPlugins (
+  mattermostConf = lib.recursiveUpdate mattermostConfWithoutPlugins (
     lib.optionalAttrs (mattermostPlugins != null) {
       PluginSettings = {
         Enable = true;
@@ -113,32 +110,32 @@ in
 {
   options = {
     services.mattermost = {
-      enable = mkEnableOption "Mattermost chat server";
+      enable = lib.mkEnableOption "Mattermost chat server";
 
-      package = mkPackageOption pkgs "mattermost" { };
+      package = lib.mkPackageOption pkgs "mattermost" { };
 
-      statePath = mkOption {
-        type = types.str;
+      statePath = lib.mkOption {
+        type = lib.types.str;
         default = "/var/lib/mattermost";
         description = "Mattermost working directory";
       };
 
-      siteUrl = mkOption {
-        type = types.str;
+      siteUrl = lib.mkOption {
+        type = lib.types.str;
         example = "https://chat.example.com";
         description = ''
           URL this Mattermost instance is reachable under, without trailing slash.
         '';
       };
 
-      siteName = mkOption {
-        type = types.str;
+      siteName = lib.mkOption {
+        type = lib.types.str;
         default = "Mattermost";
         description = "Name of this Mattermost site.";
       };
 
-      listenAddress = mkOption {
-        type = types.str;
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
         default = ":8065";
         example = "[::1]:8065";
         description = ''
@@ -146,8 +143,8 @@ in
         '';
       };
 
-      mutableConfig = mkOption {
-        type = types.bool;
+      mutableConfig = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether the Mattermost config.json is writeable by Mattermost.
@@ -163,8 +160,8 @@ in
         '';
       };
 
-      preferNixConfig = mkOption {
-        type = types.bool;
+      preferNixConfig = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           If both mutableConfig and this option are set, the Nix configuration
@@ -173,19 +170,19 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.attrs;
+      extraConfig = lib.mkOption {
+        type = lib.types.attrs;
         default = { };
         description = ''
           Additional configuration options as Nix attribute set in config.json schema.
         '';
       };
 
-      plugins = mkOption {
-        type = types.listOf (
-          types.oneOf [
-            types.path
-            types.package
+      plugins = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.oneOf [
+            lib.types.path
+            lib.types.package
           ]
         );
         default = [ ];
@@ -196,8 +193,8 @@ in
           .tar.gz files.
         '';
       };
-      environmentFile = mkOption {
-        type = types.nullOr types.path;
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           Environment file (see {manpage}`systemd.exec(5)`
@@ -213,48 +210,48 @@ in
         '';
       };
 
-      localDatabaseCreate = mkOption {
-        type = types.bool;
+      localDatabaseCreate = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Create a local PostgreSQL database for Mattermost automatically.
         '';
       };
 
-      localDatabaseName = mkOption {
-        type = types.str;
+      localDatabaseName = lib.mkOption {
+        type = lib.types.str;
         default = "mattermost";
         description = ''
           Local Mattermost database name.
         '';
       };
 
-      localDatabaseUser = mkOption {
-        type = types.str;
+      localDatabaseUser = lib.mkOption {
+        type = lib.types.str;
         default = "mattermost";
         description = ''
           Local Mattermost database username.
         '';
       };
 
-      localDatabasePassword = mkOption {
-        type = types.str;
+      localDatabasePassword = lib.mkOption {
+        type = lib.types.str;
         default = "mmpgsecret";
         description = ''
           Password for local Mattermost database user.
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "mattermost";
         description = ''
           User which runs the Mattermost service.
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "mattermost";
         description = ''
           Group which runs the Mattermost service.
@@ -262,10 +259,10 @@ in
       };
 
       matterircd = {
-        enable = mkEnableOption "Mattermost IRC bridge";
-        package = mkPackageOption pkgs "matterircd" { };
-        parameters = mkOption {
-          type = types.listOf types.str;
+        enable = lib.mkEnableOption "Mattermost IRC bridge";
+        package = lib.mkPackageOption pkgs "matterircd" { };
+        parameters = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [ ];
           example = [
             "-mmserver chat.example.com"
@@ -280,9 +277,9 @@ in
     };
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable {
-      users.users = optionalAttrs (cfg.user == "mattermost") {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      users.users = lib.optionalAttrs (cfg.user == "mattermost") {
         mattermost = {
           group = cfg.group;
           uid = config.ids.uids.mattermost;
@@ -290,7 +287,7 @@ in
         };
       };
 
-      users.groups = optionalAttrs (cfg.group == "mattermost") {
+      users.groups = lib.optionalAttrs (cfg.group == "mattermost") {
         mattermost.gid = config.ids.gids.mattermost;
       };
 
@@ -357,17 +354,17 @@ in
           LimitNOFILE = "49152";
           EnvironmentFile = cfg.environmentFile;
         };
-        unitConfig.JoinsNamespaceOf = mkIf cfg.localDatabaseCreate "postgresql.service";
+        unitConfig.JoinsNamespaceOf = lib.mkIf cfg.localDatabaseCreate "postgresql.service";
       };
     })
-    (mkIf cfg.matterircd.enable {
+    (lib.mkIf cfg.matterircd.enable {
       systemd.services.matterircd = {
         description = "Mattermost IRC bridge service";
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           User = "nobody";
           Group = "nogroup";
-          ExecStart = "${cfg.matterircd.package}/bin/matterircd ${escapeShellArgs cfg.matterircd.parameters}";
+          ExecStart = "${cfg.matterircd.package}/bin/matterircd ${lib.escapeShellArgs cfg.matterircd.parameters}";
           WorkingDirectory = "/tmp";
           PrivateTmp = true;
           Restart = "always";
