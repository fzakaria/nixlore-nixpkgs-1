From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/53] nixos/services.fcgiwrap: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:34 +0000
Message-ID: <337799.patch.4331b3bae40c@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/4331b3bae40c7091ccfe2bee9850f7ae3d045ccc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/fcgiwrap.nix | 63 +++++++++----------
 1 file changed, 30 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index 6824938fe5a0..f49f0a1fcefa 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -4,20 +4,17 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   forEachInstance =
     f:
-    flip mapAttrs' config.services.fcgiwrap.instances (
-      name: cfg: nameValuePair "fcgiwrap-${name}" (f cfg)
+    lib.flip lib.mapAttrs' config.services.fcgiwrap.instances (
+      name: cfg: lib.nameValuePair "fcgiwrap-${name}" (f cfg)
     );
 
 in
 {
   imports =
-    forEach
+    lib.forEach
       [
         "enable"
         "user"
@@ -28,7 +25,7 @@ in
       ]
       (
         attr:
-        mkRemovedOptionModule [ "services" "fcgiwrap" attr ] ''
+        lib.mkRemovedOptionModule [ "services" "fcgiwrap" attr ] ''
           The global shared fcgiwrap instance is no longer supported due to
           security issues.
           Isolated instances should instead be configured through
@@ -36,22 +33,22 @@ in
         ''
       );
 
-  options.services.fcgiwrap.instances = mkOption {
+  options.services.fcgiwrap.instances = lib.mkOption {
     description = "Configuration for fcgiwrap instances.";
     default = { };
-    type = types.attrsOf (
-      types.submodule (
+    type = lib.types.attrsOf (
+      lib.types.submodule (
         { config, ... }:
         {
           options = {
-            process.prefork = mkOption {
-              type = types.ints.positive;
+            process.prefork = lib.mkOption {
+              type = lib.types.ints.positive;
               default = 1;
               description = "Number of processes to prefork.";
             };
 
-            process.user = mkOption {
-              type = types.nullOr types.str;
+            process.user = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               description = ''
                 User as which this instance of fcgiwrap will be run.
@@ -59,14 +56,14 @@ in
               '';
             };
 
-            process.group = mkOption {
-              type = types.nullOr types.str;
+            process.group = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               description = "Group as which this instance of fcgiwrap will be run.";
             };
 
-            socket.type = mkOption {
-              type = types.enum [
+            socket.type = lib.mkOption {
+              type = lib.types.enum [
                 "unix"
                 "tcp"
                 "tcp6"
@@ -75,8 +72,8 @@ in
               description = "Socket type: 'unix', 'tcp' or 'tcp6'.";
             };
 
-            socket.address = mkOption {
-              type = types.str;
+            socket.address = lib.mkOption {
+              type = lib.types.str;
               default = "/run/fcgiwrap-${config._module.args.name}.sock";
               example = "1.2.3.4:5678";
               description = ''
@@ -85,26 +82,26 @@ in
               '';
             };
 
-            socket.user = mkOption {
-              type = types.nullOr types.str;
+            socket.user = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               description = ''
                 User to be set as owner of the UNIX socket.
               '';
             };
 
-            socket.group = mkOption {
-              type = types.nullOr types.str;
+            socket.group = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               description = ''
                 Group to be set as owner of the UNIX socket.
               '';
             };
 
-            socket.mode = mkOption {
-              type = types.nullOr types.str;
+            socket.mode = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = if config.socket.type == "unix" then "0600" else null;
-              defaultText = literalExpression ''
+              defaultText = lib.literalExpression ''
                 if config.socket.type == "unix" then "0600" else null
               '';
               description = ''
@@ -119,8 +116,8 @@ in
   };
 
   config = {
-    assertions = concatLists (
-      mapAttrsToList (name: cfg: [
+    assertions = lib.concatLists (
+      lib.mapAttrsToList (name: cfg: [
         {
           assertion = cfg.socket.type == "unix" -> cfg.socket.user != null;
           message = "Socket owner is required for the UNIX socket type.";
@@ -146,17 +143,17 @@ in
 
     systemd.services = forEachInstance (cfg: {
       after = [ "nss-user-lookup.target" ];
-      wantedBy = optional (cfg.socket.type != "unix") "multi-user.target";
+      wantedBy = lib.optional (cfg.socket.type != "unix") "multi-user.target";
 
       serviceConfig =
         {
           ExecStart = ''
             ${pkgs.fcgiwrap}/sbin/fcgiwrap ${
-              cli.toGNUCommandLineShell { } (
+              lib.cli.toGNUCommandLineShell { } (
                 {
                   c = cfg.process.prefork;
                 }
-                // (optionalAttrs (cfg.socket.type != "unix") {
+                // (lib.optionalAttrs (cfg.socket.type != "unix") {
                   s = "${cfg.socket.type}:${cfg.socket.address}";
                 })
               )
@@ -178,7 +175,7 @@ in
 
     systemd.sockets = forEachInstance (
       cfg:
-      mkIf (cfg.socket.type == "unix") {
+      lib.mkIf (cfg.socket.type == "unix") {
         wantedBy = [ "sockets.target" ];
         socketConfig = {
           ListenStream = cfg.socket.address;
