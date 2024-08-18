From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nixos/services.dragonflydb: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:02 +0000
Message-ID: <335603.patch.f06f3a7973bd@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/f06f3a7973bd9196e4296afd08c19a99e23c9a76
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/databases/dragonflydb.nix        | 49 +++++++++----------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/databases/dragonflydb.nix b/nixos/modules/services/databases/dragonflydb.nix
index 220605c8b475..9024b584abc3 100644
--- a/nixos/modules/services/databases/dragonflydb.nix
+++ b/nixos/modules/services/databases/dragonflydb.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.dragonflydb;
   dragonflydb = pkgs.dragonflydb;
@@ -25,22 +22,22 @@ in
 
   options = {
     services.dragonflydb = {
-      enable = mkEnableOption "DragonflyDB";
+      enable = lib.mkEnableOption "DragonflyDB";
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "dragonfly";
         description = "The user to run DragonflyDB as";
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 6379;
         description = "The TCP port to accept connections.";
       };
 
-      bind = mkOption {
-        type = with types; nullOr str;
+      bind = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = "127.0.0.1";
         description = ''
           The IP interface to bind to.
@@ -48,15 +45,15 @@ in
         '';
       };
 
-      requirePass = mkOption {
-        type = with types; nullOr str;
+      requirePass = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         description = "Password for database";
         example = "letmein!";
       };
 
-      maxMemory = mkOption {
-        type = with types; nullOr ints.unsigned;
+      maxMemory = lib.mkOption {
+        type = with lib.types; nullOr ints.unsigned;
         default = null;
         description = ''
           The maximum amount of memory to use for storage (in bytes).
@@ -64,8 +61,8 @@ in
         '';
       };
 
-      memcachePort = mkOption {
-        type = with types; nullOr port;
+      memcachePort = lib.mkOption {
+        type = with lib.types; nullOr port;
         default = null;
         description = ''
           To enable memcached compatible API on this port.
@@ -73,8 +70,8 @@ in
         '';
       };
 
-      keysOutputLimit = mkOption {
-        type = types.ints.unsigned;
+      keysOutputLimit = lib.mkOption {
+        type = lib.types.ints.unsigned;
         default = 8192;
         description = ''
           Maximum number of returned keys in keys command.
@@ -83,14 +80,14 @@ in
         '';
       };
 
-      dbNum = mkOption {
-        type = with types; nullOr ints.unsigned;
+      dbNum = lib.mkOption {
+        type = with lib.types; nullOr ints.unsigned;
         default = null;
         description = "Maximum number of supported databases for `select`";
       };
 
-      cacheMode = mkOption {
-        type = with types; nullOr bool;
+      cacheMode = lib.mkOption {
+        type = with lib.types; nullOr bool;
         default = null;
         description = ''
           Once this mode is on, Dragonfly will evict items least likely to be stumbled
@@ -102,14 +99,14 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.dragonflydb.enable {
+  config = lib.mkIf config.services.dragonflydb.enable {
 
-    users.users = optionalAttrs (cfg.user == "dragonfly") {
+    users.users = lib.optionalAttrs (cfg.user == "dragonfly") {
       dragonfly.description = "DragonflyDB server user";
       dragonfly.isSystemUser = true;
       dragonfly.group = "dragonfly";
     };
-    users.groups = optionalAttrs (cfg.user == "dragonfly") { dragonfly = { }; };
+    users.groups = lib.optionalAttrs (cfg.user == "dragonfly") { dragonfly = { }; };
 
     environment.systemPackages = [ dragonflydb ];
 
@@ -120,7 +117,7 @@ in
       after = [ "network.target" ];
 
       serviceConfig = {
-        ExecStart = "${dragonflydb}/bin/dragonfly --alsologtostderr ${builtins.concatStringsSep " " (attrsets.mapAttrsToList (n: v: "--${n} ${strings.escapeShellArg v}") settings)}";
+        ExecStart = "${dragonflydb}/bin/dragonfly --alsologtostderr ${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "--${n} ${lib.escapeShellArg v}") settings)}";
 
         User = cfg.user;
 
