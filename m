From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: initialize appconfig
Date: Sun, 13 Oct 2024 09:19:40 +0000
Message-ID: <348222.patch.769de9cd485e@nixpkgs.nixlore.dev>
In-Reply-To: <348222@nixpkgs.nixlore.dev>
References: <348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348222/commits/769de9cd485ec6a8621986c4ae1ea0acf71f3bd9
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow app-specific configuration options to be set from the config on startup.
---
 nixos/modules/services/web-apps/nextcloud.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index fcaca9244c76..69742cd226d5 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -281,6 +281,19 @@ in {
         If set to false, apps need to be enabled in the Nextcloud web user interface or with `nextcloud-occ app:enable`.
       '';
     };
+    appConfig = mkOption {
+      type = with types; attrsOf (attrsOf (oneOf [ str int bool ]));
+      default = {};
+      example = ''
+        theming = {
+          name = "My Nextcloud";
+        };
+      '';
+      description = ''
+        App configuration, to be applied at startup with 'occ <appid>:config <configkey> <configvalue>',
+        e.g. 'occ theming:config name "My Nextcloud"'.
+      '';
+    };
     appstoreEnable = mkOption {
       type = types.nullOr types.bool;
       default = null;
@@ -961,6 +974,17 @@ in {
             ${occ}/bin/nextcloud-occ maintenance:install \
                 ${installFlags}
           '';
+          occApplyAppConfig = concatStringsSep "\n" (
+            concatMap (
+              appid:
+              (map (
+                configkey:
+                "${occ}/bin/nextcloud-occ ${appid}:config ${configkey} ${
+                  escapeShellArg cfg.appConfig.${appid}.${configkey}
+                }"
+              ) (attrNames cfg.appConfig.${appid}))
+            ) (attrNames cfg.appConfig)
+          );
           occSetTrustedDomainsCmd = concatStringsSep "\n" (imap0
             (i: v: ''
               ${occ}/bin/nextcloud-occ config:system:set trusted_domains \
@@ -1016,6 +1040,8 @@ in {
                 ${occ}/bin/nextcloud-occ app:enable ${concatStringsSep " " (attrNames cfg.extraApps)}
             ''}
 
+            ${occApplyAppConfig}
+
             ${occSetTrustedDomainsCmd}
           '';
           serviceConfig.Type = "oneshot";
