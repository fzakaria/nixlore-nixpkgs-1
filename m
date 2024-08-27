From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/56] nixos/services.fcron: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:07 +0000
Message-ID: <337780.patch.ed7294a7d6e2@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/ed7294a7d6e2239b63eb2adbddbe898dcd7b30ae
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/fcron.nix | 37 ++++++++++-----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index 9beebb6dba6c..d9f05a614b2f 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -4,20 +4,17 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.fcron;
 
-  queuelen = optionalString (cfg.queuelen != null) "-q ${toString cfg.queuelen}";
+  queuelen = lib.optionalString (cfg.queuelen != null) "-q ${toString cfg.queuelen}";
 
   # Duplicate code, also found in cron.nix. Needs deduplication.
   systemCronJobs = ''
     SHELL=${pkgs.bash}/bin/bash
     PATH=${config.system.path}/bin:${config.system.path}/sbin
-    ${optionalString (config.services.cron.mailto != null) ''
+    ${lib.optionalString (config.services.cron.mailto != null) ''
       MAILTO="${config.services.cron.mailto}"
     ''}
     NIX_CONF_DIR=/etc/nix
@@ -25,7 +22,7 @@ let
   '';
 
   allowdeny = target: users: {
-    source = pkgs.writeText "fcron.${target}" (concatStringsSep "\n" users);
+    source = pkgs.writeText "fcron.${target}" (lib.concatStringsSep "\n" users);
     target = "fcron.${target}";
     mode = "644";
     gid = config.ids.gids.fcron;
@@ -41,14 +38,14 @@ in
 
     services.fcron = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable the {command}`fcron` daemon.";
       };
 
-      allow = mkOption {
-        type = types.listOf types.str;
+      allow = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "all" ];
         description = ''
           Users allowed to use fcrontab and fcrondyn (one name per
@@ -56,26 +53,26 @@ in
         '';
       };
 
-      deny = mkOption {
-        type = types.listOf types.str;
+      deny = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = "Users forbidden from using fcron.";
       };
 
-      maxSerialJobs = mkOption {
-        type = types.int;
+      maxSerialJobs = lib.mkOption {
+        type = lib.types.int;
         default = 1;
         description = "Maximum number of serial jobs which can run simultaneously.";
       };
 
-      queuelen = mkOption {
-        type = types.nullOr types.int;
+      queuelen = lib.mkOption {
+        type = lib.types.nullOr lib.types.int;
         default = null;
         description = "Number of jobs the serial queue and the lavg queue can contain.";
       };
 
-      systab = mkOption {
-        type = types.lines;
+      systab = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''The "system" crontab contents.'';
       };
@@ -85,11 +82,11 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.fcron.systab = systemCronJobs;
 
-    environment.etc = listToAttrs (
+    environment.etc = lib.listToAttrs (
       map
         (x: {
           name = x.target;
