From: "Mike Kusold" <git@mikekusold.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/couchdb: Convert extraConfig to follow RFC42
Date: Thu, 21 Nov 2024 22:02:48 +0000
Message-ID: <358006.patch.aed11df8a5bf@nixpkgs.nixlore.dev>
In-Reply-To: <358006@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006/commits/aed11df8a5bf171fb36e46461f3bbc099163c5b3
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/couchdb.nix | 57 +++++++++-----------
 1 file changed, 25 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
index 0a6e3d2d47ec..a438ca83229c 100644
--- a/nixos/modules/services/databases/couchdb.nix
+++ b/nixos/modules/services/databases/couchdb.nix
@@ -9,33 +9,28 @@ let
   cfg = config.services.couchdb;
   opt = options.services.couchdb;
 
-  optionsConfigFile = pkgs.writeText "couchdb.ini" (
-    ''
-      [couchdb]
-      database_dir = ${cfg.databaseDir}
-      uri_file = ${cfg.uriFile}
-      view_index_dir = ${cfg.viewIndexDir}
-    ''
-    + (
-      lib.optionalString (cfg.adminPass != null) ''
-        [admins]
-        ${cfg.adminUser} = ${cfg.adminPass}
-      ''
-      + ''
-        [chttpd]
-      ''
-    )
-    + ''
-      port = ${toString cfg.port}
-      bind_address = ${cfg.bindAddress}
-
-      [log]
-      file = ${cfg.logFile}
-    ''
-    + (lib.optionalString (cfg.extraConfig != "") ''
-      ${cfg.extraConfig}
-    '')
-  );
+  baseConfig = {
+    couchdb = {
+      database_dir = cfg.databaseDir;
+      uri_file = cfg.uriFile;
+      view_index_dir = cfg.viewIndexDir;
+    };
+    chttpd = {
+      port = cfg.port;
+      bind_address = cfg.bindAddress;
+    };
+    log = {
+      file = cfg.logFile;
+    };
+  };
+  adminConfig = lib.optionalAttrs (cfg.adminPass != null) {
+    admins = {
+      "${cfg.adminUser}" = cfg.adminPass;
+    };
+  };
+  appConfig = lib.recursiveUpdate (lib.recursiveUpdate baseConfig adminConfig) cfg.extraConfig;
+
+  optionsConfigFile = pkgs.writeText "couchdb.ini" (lib.generators.toINI { } appConfig);
 
   # we are actually specifying 5 configuration files:
   # 1. the preinstalled default.ini
@@ -150,11 +145,9 @@ in
       };
 
       extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = ''
-          Extra configuration. Overrides any other configuration.
-        '';
+        type = lib.types.attrs;
+        default = { };
+        description = "Extra configuration options for CouchDB";
       };
       extraConfigFiles = lib.mkOption {
         type = lib.types.listOf lib.types.path;
