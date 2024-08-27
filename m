From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/53] nixos/services.uwsgi: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:57 +0000
Message-ID: <337799.patch.fbf695c52acd@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/fbf695c52acdc28a2076a3d8d5cbadbcbd67ae92
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/uwsgi.nix | 69 ++++++++++----------
 1 file changed, 33 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index f35a2ba22977..0fcd95e4adaf 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.uwsgi;
 
@@ -27,13 +24,13 @@ let
     name: c:
     let
       plugins' =
-        if any (n: !any (m: m == n) cfg.plugins) (c.plugins or [ ]) then
+        if lib.any (n: !lib.any (m: m == n) cfg.plugins) (c.plugins or [ ]) then
           throw "`plugins` attribute in uWSGI configuration contains plugins not in config.services.uwsgi.plugins"
         else
           c.plugins or cfg.plugins;
-      plugins = unique plugins';
+      plugins = lib.unique plugins';
 
-      hasPython = v: filter (n: n == "python${v}") plugins != [ ];
+      hasPython = v: lib.filter (n: n == "python${v}") plugins != [ ];
       hasPython2 = hasPython "2";
       hasPython3 = hasPython "3";
 
@@ -59,16 +56,16 @@ let
               "type"
               "pythonPackages"
             ]
-            // optionalAttrs (python != null) {
+            // lib.optionalAttrs (python != null) {
               pyhome = "${pythonEnv}";
               env =
                 # Argh, uwsgi expects list of key-values there instead of a dictionary.
                 let
-                  envs = partition (hasPrefix "PATH=") (c.env or [ ]);
-                  oldPaths = map (x: substring (stringLength "PATH=") (stringLength x) x) envs.right;
+                  envs = lib.partition (lib.hasPrefix "PATH=") (c.env or [ ]);
+                  oldPaths = map (x: lib.substring (lib.stringLength "PATH=") (lib.stringLength x) x) envs.right;
                   paths = oldPaths ++ [ "${pythonEnv}/bin" ];
                 in
-                [ "PATH=${concatStringsSep ":" paths}" ] ++ envs.wrong;
+                [ "PATH=${lib.concatStringsSep ":" paths}" ] ++ envs.wrong;
             }
           else if isEmperor then
             {
@@ -78,7 +75,7 @@ let
                 else
                   pkgs.buildEnv {
                     name = "vassals";
-                    paths = mapAttrsToList buildCfg c.vassals;
+                    paths = lib.mapAttrsToList buildCfg c.vassals;
                   };
             }
             // removeAttrs c [
@@ -98,26 +95,26 @@ in
   options = {
     services.uwsgi = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Enable uWSGI";
       };
 
-      runDir = mkOption {
-        type = types.path;
+      runDir = lib.mkOption {
+        type = lib.types.path;
         default = "/run/uwsgi";
         description = "Where uWSGI communication sockets can live";
       };
 
-      package = mkOption {
-        type = types.package;
+      package = lib.mkOption {
+        type = lib.types.package;
         internal = true;
       };
 
-      instance = mkOption {
+      instance = lib.mkOption {
         type =
-          with types;
+          with lib.types;
           let
             valueType =
               nullOr (oneOf [
@@ -143,7 +140,7 @@ in
         default = {
           type = "normal";
         };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             type = "emperor";
             vassals = {
@@ -170,29 +167,29 @@ in
         '';
       };
 
-      plugins = mkOption {
-        type = types.listOf types.str;
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = "Plugins used with uWSGI";
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "uwsgi";
         description = "User account under which uWSGI runs.";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "uwsgi";
         description = "Group account under which uWSGI runs.";
       };
 
-      capabilities = mkOption {
-        type = types.listOf types.str;
-        apply = caps: caps ++ optionals isEmperor imperialPowers;
+      capabilities = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        apply = caps: caps ++ lib.optionals isEmperor imperialPowers;
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [
             "CAP_NET_BIND_SERVICE" # bind on ports <1024
             "CAP_NET_RAW"          # open raw sockets
@@ -217,8 +214,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = optional (cfg.runDir != "/run/uwsgi") ''
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = lib.optional (cfg.runDir != "/run/uwsgi") ''
       d ${cfg.runDir} 775 ${cfg.user} ${cfg.group}
     '';
 
@@ -235,23 +232,23 @@ in
         KillSignal = "SIGQUIT";
         AmbientCapabilities = cfg.capabilities;
         CapabilityBoundingSet = cfg.capabilities;
-        RuntimeDirectory = mkIf (cfg.runDir == "/run/uwsgi") "uwsgi";
+        RuntimeDirectory = lib.mkIf (cfg.runDir == "/run/uwsgi") "uwsgi";
       };
     };
 
-    users.users = optionalAttrs (cfg.user == "uwsgi") {
+    users.users = lib.optionalAttrs (cfg.user == "uwsgi") {
       uwsgi = {
         group = cfg.group;
         uid = config.ids.uids.uwsgi;
       };
     };
 
-    users.groups = optionalAttrs (cfg.group == "uwsgi") {
+    users.groups = lib.optionalAttrs (cfg.group == "uwsgi") {
       uwsgi.gid = config.ids.gids.uwsgi;
     };
 
     services.uwsgi.package = pkgs.uwsgi.override {
-      plugins = unique cfg.plugins;
+      plugins = lib.unique cfg.plugins;
     };
   };
 }
