From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/64] nixos/redmine: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:30 +0000
Message-ID: <343796.patch.b06e0edfa425@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/b06e0edfa425d5ad4c85359d9b1c796606d0adfd
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 49 ++++++++++++++-----------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 026e4eae6d70..443e04f76203 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -327,28 +327,33 @@ in
     };
 
     # create symlinks for the basic directory layout the redmine package expects
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/cache' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/config' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/files' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/plugins' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/public' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/public/plugin_assets' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/public/themes' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/tmp' 0750 ${cfg.user} ${cfg.group} - -"
-
-      "d /run/redmine - - - - -"
-      "d /run/redmine/public - - - - -"
-      "L+ /run/redmine/config - - - - ${cfg.stateDir}/config"
-      "L+ /run/redmine/files - - - - ${cfg.stateDir}/files"
-      "L+ /run/redmine/log - - - - ${cfg.stateDir}/log"
-      "L+ /run/redmine/plugins - - - - ${cfg.stateDir}/plugins"
-      "L+ /run/redmine/public/plugin_assets - - - - ${cfg.stateDir}/public/plugin_assets"
-      "L+ /run/redmine/public/themes - - - - ${cfg.stateDir}/public/themes"
-      "L+ /run/redmine/tmp - - - - ${cfg.stateDir}/tmp"
-    ];
+    systemd.tmpfiles.settings."10-redmine" = let
+      defaultConfig = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    in {
+      "${cfg.stateDir}" = defaultConfig;
+      "${cfg.stateDir}/cache" = defaultConfig;
+      "${cfg.stateDir}/config" = defaultConfig;
+      "${cfg.stateDir}/files" = defaultConfig;
+      "${cfg.stateDir}/log" = defaultConfig;
+      "${cfg.stateDir}/plugins" = defaultConfig;
+      "${cfg.stateDir}/public" = defaultConfig;
+      "${cfg.stateDir}/public/plugin_assets" = defaultConfig;
+      "${cfg.stateDir}/public/themes" = defaultConfig;
+      "${cfg.stateDir}/tmp" = defaultConfig;
+
+      "/run/redmine".d = { };
+      "/run/redmine/public".d = { };
+      "/run/redmine/config"."L+".argument = "${cfg.stateDir}/config";
+      "/run/redmine/files"."L+".argument = "${cfg.stateDir}/files";
+      "/run/redmine/log"."L+".argument = "${cfg.stateDir}/log";
+      "/run/redmine/plugins"."L+".argument = "${cfg.stateDir}/plugins";
+      "/run/redmine/public/plugin_assets"."L+".argument = "${cfg.stateDir}/public/plugin_assets";
+      "/run/redmine/public/themes"."L+".argument = "${cfg.stateDir}/public/themes";
+      "/run/redmine/tmp"."L+".argument = "${cfg.stateDir}/tmp";
+    };
 
     systemd.services.redmine = {
       after = [ "network.target" ] ++ optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
