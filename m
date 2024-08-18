From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] nixos/services.gemstash: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:30 +0000
Message-ID: <335647.patch.e8df83b3d2f0@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/e8df83b3d2f007747f10cc1860c8541ef720a1c6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/development/gemstash.nix | 44 +++++++++----------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
index 367930dadfb8..6184180552ae 100644
--- a/nixos/modules/services/development/gemstash.nix
+++ b/nixos/modules/services/development/gemstash.nix
@@ -1,66 +1,64 @@
 { lib, pkgs, config, ... }:
-with lib;
-
 let
   settingsFormat = pkgs.formats.yaml { };
 
   # gemstash uses a yaml config where the keys are ruby symbols,
   # which means they start with ':'. This would be annoying to use
   # on the nix side, so we rewrite plain names instead.
-  prefixColon = s: listToAttrs (map
+  prefixColon = s: lib.listToAttrs (map
     (attrName: {
       name = ":${attrName}";
       value =
-        if isAttrs s.${attrName}
+        if lib.isAttrs s.${attrName}
         then prefixColon s."${attrName}"
         else s."${attrName}";
     })
-    (attrNames s));
+    (lib.attrNames s));
 
   # parse the port number out of the tcp://ip:port bind setting string
-  parseBindPort = bind: strings.toInt (last (strings.splitString ":" bind));
+  parseBindPort = bind: lib.strings.toInt (lib.last (lib.strings.splitString ":" bind));
 
   cfg = config.services.gemstash;
 in
 {
   options.services.gemstash = {
-    enable = mkEnableOption "gemstash, a cache for rubygems.org and a private gem server";
+    enable = lib.mkEnableOption "gemstash, a cache for rubygems.org and a private gem server";
 
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to open the firewall for the port in {option}`services.gemstash.bind`.
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       default = {};
       description = ''
         Configuration for Gemstash. The details can be found at in
         [gemstash documentation](https://github.com/rubygems/gemstash/blob/master/man/gemstash-configuration.5.md).
         Each key set here is automatically prefixed with ":" to match the gemstash expectations.
       '';
-      type = types.submodule {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
         options = {
-          base_path = mkOption {
-            type = types.path;
+          base_path = lib.mkOption {
+            type = lib.types.path;
             default = "/var/lib/gemstash";
             description = "Path to store the gem files and the sqlite database. If left unchanged, the directory will be created.";
           };
-          bind = mkOption {
-            type = types.str;
+          bind = lib.mkOption {
+            type = lib.types.str;
             default = "tcp://0.0.0.0:9292";
             description = "Host and port combination for the server to listen on.";
           };
-          db_adapter = mkOption {
-            type = types.nullOr (types.enum [ "sqlite3" "postgres" "mysql" "mysql2" ]);
+          db_adapter = lib.mkOption {
+            type = lib.types.nullOr (lib.types.enum [ "sqlite3" "postgres" "mysql" "mysql2" ]);
             default = null;
             description = "Which database type to use. For choices other than sqlite3, the dbUrl has to be specified as well.";
           };
-          db_url = mkOption {
-            type = types.nullOr types.str;
+          db_url = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
             default = null;
             description = "The database to connect to when using postgres, mysql, or mysql2.";
           };
@@ -70,7 +68,7 @@ in
   };
 
   config =
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       users = {
         users.gemstash = {
           group = "gemstash";
@@ -79,12 +77,12 @@ in
         groups.gemstash = { };
       };
 
-      networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ (parseBindPort cfg.settings.bind) ];
+      networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ (parseBindPort cfg.settings.bind) ];
 
       systemd.services.gemstash = {
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
-        serviceConfig = mkMerge [
+        serviceConfig = lib.mkMerge [
           {
             ExecStart = "${pkgs.gemstash}/bin/gemstash start --no-daemonize --config-file ${settingsFormat.generate "gemstash.yaml" (prefixColon cfg.settings)}";
             NoNewPrivileges = true;
@@ -94,7 +92,7 @@ in
             RestrictSUIDSGID = true;
             LockPersonality = true;
           }
-          (mkIf (cfg.settings.base_path == "/var/lib/gemstash") {
+          (lib.mkIf (cfg.settings.base_path == "/var/lib/gemstash") {
             StateDirectory = "gemstash";
           })
         ];
