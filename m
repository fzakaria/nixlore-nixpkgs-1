From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: add themeDevMode feature
Date: Sat, 22 Jun 2024 21:36:40 +0000
Message-ID: <321835.patch.2a63d4200ce1@nixpkgs.nixlore.dev>
In-Reply-To: <321835@nixpkgs.nixlore.dev>
References: <321835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321835/commits/2a63d4200ce1de28925a963f9e23bcc5c081cceb
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 45 +++++++++++++++-----
 1 file changed, 35 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 36bae2575974..7ffe28881f0f 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -6,6 +6,7 @@ let
 
   inherit (lib)
     types
+    mkEnableOption
     mkMerge
     mkOption
     mkChangedOptionModule
@@ -95,15 +96,7 @@ in
         else value;
     in
     {
-      enable = mkOption {
-        type = bool;
-        default = false;
-        example = true;
-        description = ''
-          Whether to enable the Keycloak identity and access management
-          server.
-        '';
-      };
+      enable = mkEnableOption "the Keycloak identity and access management server";
 
       sslCertificate = mkOption {
         type = nullOr path;
@@ -272,6 +265,25 @@ in
         '';
       };
 
+      themeDevMode = {
+        enable = mkEnableOption ''
+          the theme devleopment mode. This is a quite huge performance deficit as caching of themes is disabled.
+
+          This requires `services.keycloak.themeDevMode.themeDirPath` to be set.
+          `service.keycloak.themes` is ignored when this option is true
+        '';
+
+        themesDirPath = mkOption {
+          type = str;
+          default = "";
+          description = ''
+            The path to the themes directory if the theme development mode is activated.
+
+            This directory should have the format <theme name>/<area>.
+          '';
+        };
+      };
+
       settings = mkOption {
         type = lib.types.submodule {
           freeformType = attrsOf (nullOr (oneOf [ str int bool (attrsOf path) ]));
@@ -445,6 +457,8 @@ in
         ${concatStringsSep "\n" (mapAttrsToList (name: theme: "linkTheme ${theme} ${escapeShellArg name}") cfg.themes)}
       '';
 
+      themesPath = if cfg.themeDevMode.enable then cfg.themeDevMode.themesDirPath else themesBundle;
+
       keycloakConfig = lib.generators.toKeyValue {
         mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
           mkValueString = v:
@@ -468,6 +482,8 @@ in
     in
     mkIf cfg.enable
       {
+        warnings = optionals (cfg.themeDevMode.enable && cfg.themes != {}) [ "`services.keycloak.themes` is ignored when `services.keycloak.themeDevMode.enable` is true." ];
+
         assertions = [
           {
             assertion = (cfg.database.useSSL && cfg.database.type == "postgresql") -> (cfg.database.caCert != null);
@@ -493,6 +509,10 @@ in
               See [New Hostname options](https://www.keycloak.org/docs/25.0.0/upgrading/#new-hostname-options) for details.
             '';
           }
+          {
+            assertion = cfg.themeDevMode.enable -> (cfg.themeDevMode.themesDirPath != "");
+            message = "`services.keycloak.themeDevMode.enable` requires `services.keycloak.themeDevMode.themesDirPath` to be set";
+          }
         ];
 
         environment.systemPackages = [ keycloakBuild ];
@@ -534,6 +554,11 @@ in
               https-certificate-file = "/run/keycloak/ssl/ssl_cert";
               https-certificate-key-file = "/run/keycloak/ssl/ssl_key";
             })
+            (mkIf cfg.themeDevMode.enable {
+              spi-theme-static-max-age = -1;
+              spi-theme-cache-themes = false;
+              spi-theme-cache-templates = false;
+            })
           ];
 
         systemd.services.keycloakPostgreSQLInit = mkIf createLocalPostgreSQL {
@@ -652,7 +677,7 @@ in
 
               umask u=rwx,g=,o=
 
-              ln -s ${themesBundle} /run/keycloak/themes
+              ln -s ${themesPath} /run/keycloak/themes
               ln -s ${keycloakBuild}/providers /run/keycloak/
 
               install -D -m 0600 ${confFile} /run/keycloak/conf/keycloak.conf
