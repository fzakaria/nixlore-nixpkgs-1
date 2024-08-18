From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nixos/services._3proxy: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:13 +0000
Message-ID: <335631.patch.02bb53fbc36d@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/02bb53fbc36d8f3bb9417b38f8e7bc39deba3ccc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 139 +++++++++----------
 1 file changed, 69 insertions(+), 70 deletions(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index 865916f7aff5..03c67ed2f6f8 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -1,21 +1,20 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   pkg = pkgs._3proxy;
   cfg = config.services._3proxy;
-  optionalList = list: if list == [ ] then "*" else concatMapStringsSep "," toString list;
+  optionalList = list: if list == [ ] then "*" else lib.concatMapStringsSep "," toString list;
 in {
   options.services._3proxy = {
-    enable = mkEnableOption "3proxy";
-    confFile = mkOption {
-      type = types.path;
+    enable = lib.mkEnableOption "3proxy";
+    confFile = lib.mkOption {
+      type = lib.types.path;
       example = "/var/lib/3proxy/3proxy.conf";
       description = ''
         Ignore all other 3proxy options and load configuration from this file.
       '';
     };
-    usersFile = mkOption {
-      type = types.nullOr types.path;
+    usersFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/var/lib/3proxy/3proxy.passwd";
       description = ''
@@ -40,11 +39,11 @@ in {
         Consult [documentation](https://github.com/z3APA3A/3proxy/wiki/How-To-%28incomplete%29#USERS) for more information.
       '';
     };
-    services = mkOption {
-      type = types.listOf (types.submodule {
+    services = lib.mkOption {
+      type = lib.types.listOf (lib.types.submodule {
         options = {
-          type = mkOption {
-            type = types.enum [
+          type = lib.mkOption {
+            type = lib.types.enum [
               "proxy"
               "socks"
               "pop3p"
@@ -68,32 +67,32 @@ in {
               - `"udppm"`: UDP portmapper.
             '';
           };
-          bindAddress = mkOption {
-            type = types.str;
+          bindAddress = lib.mkOption {
+            type = lib.types.str;
             default = "[::]";
             example = "127.0.0.1";
             description = ''
               Address used for service.
             '';
           };
-          bindPort = mkOption {
-            type = types.nullOr types.int;
+          bindPort = lib.mkOption {
+            type = lib.types.nullOr lib.types.int;
             default = null;
             example = 3128;
             description = ''
               Override default port used for service.
             '';
           };
-          maxConnections = mkOption {
-            type = types.int;
+          maxConnections = lib.mkOption {
+            type = lib.types.int;
             default = 100;
             example = 1000;
             description = ''
               Maximum number of simulationeous connections to this service.
             '';
           };
-          auth = mkOption {
-            type = types.listOf (types.enum [ "none" "iponly" "strong" ]);
+          auth = lib.mkOption {
+            type = lib.types.listOf (lib.types.enum [ "none" "iponly" "strong" ]);
             example = [ "iponly" "strong" ];
             description = ''
               Authentication type. The following values are valid:
@@ -122,11 +121,11 @@ in {
               In this example strong username authentication is not required to access 192.168.0.0/16.
             '';
           };
-          acl = mkOption {
-            type = types.listOf (types.submodule {
+          acl = lib.mkOption {
+            type = lib.types.listOf (lib.types.submodule {
               options = {
-                rule = mkOption {
-                  type = types.enum [ "allow" "deny" ];
+                rule = lib.mkOption {
+                  type = lib.types.enum [ "allow" "deny" ];
                   example = "allow";
                   description = ''
                     ACL rule. The following values are valid:
@@ -135,24 +134,24 @@ in {
                     - `"deny"`: connections not allowed.
                   '';
                 };
-                users = mkOption {
-                  type = types.listOf types.str;
+                users = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
                   default = [ ];
                   example = [ "user1" "user2" "user3" ];
                   description = ''
                     List of users, use empty list for any.
                   '';
                 };
-                sources = mkOption {
-                  type = types.listOf types.str;
+                sources = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
                   default = [ ];
                   example = [ "127.0.0.1" "192.168.1.0/24" ];
                   description = ''
                     List of source IP range, use empty list for any.
                   '';
                 };
-                targets = mkOption {
-                  type = types.listOf types.str;
+                targets = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
                   default = [ ];
                   example = [ "127.0.0.1" "192.168.1.0/24" ];
                   description = ''
@@ -162,8 +161,8 @@ in {
                     Hostname is only checked if hostname presents in request.
                   '';
                 };
-                targetPorts = mkOption {
-                  type = types.listOf types.int;
+                targetPorts = lib.mkOption {
+                  type = lib.types.listOf lib.types.int;
                   default = [ ];
                   example = [ 80 443 ];
                   description = ''
@@ -173,7 +172,7 @@ in {
               };
             });
             default = [ ];
-            example = literalExpression ''
+            example = lib.literalExpression ''
               [
                 {
                   rule = "allow";
@@ -192,8 +191,8 @@ in {
               Use this option to limit user access to resources.
             '';
           };
-          extraArguments = mkOption {
-            type = types.nullOr types.str;
+          extraArguments = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
             default = null;
             example = "-46";
             description = ''
@@ -201,8 +200,8 @@ in {
               Consult "Options" section in [documentation](https://github.com/z3APA3A/3proxy/wiki/3proxy.cfg) for available arguments.
             '';
           };
-          extraConfig = mkOption {
-            type = types.nullOr types.lines;
+          extraConfig = lib.mkOption {
+            type = lib.types.nullOr lib.types.lines;
             default = null;
             description = ''
               Extra configuration for service. Use this to configure things like bandwidth limiter or ACL-based redirection.
@@ -212,7 +211,7 @@ in {
         };
       });
       default = [ ];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         [
           {
             type = "proxy";
@@ -238,15 +237,15 @@ in {
         Use this option to define 3proxy services.
       '';
     };
-    denyPrivate = mkOption {
-      type = types.bool;
+    denyPrivate = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to deny access to private IP ranges including loopback.
       '';
     };
-    privateRanges = mkOption {
-      type = types.listOf types.str;
+    privateRanges = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [
         "0.0.0.0/8"
         "127.0.0.0/8"
@@ -262,11 +261,11 @@ in {
         What IP ranges to deny access when denyPrivate is set tu true.
       '';
     };
-    resolution = mkOption {
-      type = types.submodule {
+    resolution = lib.mkOption {
+      type = lib.types.submodule {
         options = {
-          nserver = mkOption {
-            type = types.listOf types.str;
+          nserver = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
             default = [ ];
             example = [ "127.0.0.53" "192.168.1.3:5353/tcp" ];
             description = ''
@@ -276,20 +275,20 @@ in {
               default system name resolution functions are used.
             '';
           };
-          nscache = mkOption {
-            type = types.int;
+          nscache = lib.mkOption {
+            type = lib.types.int;
             default = 65535;
             description = "Set name cache size for IPv4.";
           };
-          nscache6 = mkOption {
-            type = types.int;
+          nscache6 = lib.mkOption {
+            type = lib.types.int;
             default = 65535;
             description = "Set name cache size for IPv6.";
           };
-          nsrecord = mkOption {
-            type = types.attrsOf types.str;
+          nsrecord = lib.mkOption {
+            type = lib.types.attrsOf lib.types.str;
             default = { };
-            example = literalExpression ''
+            example = lib.literalExpression ''
               {
                 "files.local" = "192.168.1.12";
                 "site.local" = "192.168.1.43";
@@ -304,8 +303,8 @@ in {
         Use this option to configure name resolution and DNS caching.
       '';
     };
-    extraConfig = mkOption {
-      type = types.nullOr types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.nullOr lib.types.lines;
       default = null;
       description = ''
         Extra configuration, appended to the 3proxy configuration file.
@@ -314,33 +313,33 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    services._3proxy.confFile = mkDefault (pkgs.writeText "3proxy.conf" ''
+  config = lib.mkIf cfg.enable {
+    services._3proxy.confFile = lib.mkDefault (pkgs.writeText "3proxy.conf" ''
       # log to stdout
       log
 
-      ${concatMapStringsSep "\n" (x: "nserver " + x) cfg.resolution.nserver}
+      ${lib.concatMapStringsSep "\n" (x: "nserver " + x) cfg.resolution.nserver}
 
       nscache ${toString cfg.resolution.nscache}
       nscache6 ${toString cfg.resolution.nscache6}
 
-      ${concatMapStringsSep "\n" (x: "nsrecord " + x)
-      (mapAttrsToList (name: value: "${name} ${value}")
+      ${lib.concatMapStringsSep "\n" (x: "nsrecord " + x)
+      (lib.mapAttrsToList (name: value: "${name} ${value}")
         cfg.resolution.nsrecord)}
 
-      ${optionalString (cfg.usersFile != null)
+      ${lib.optionalString (cfg.usersFile != null)
         ''users $"${cfg.usersFile}"''
       }
 
-      ${concatMapStringsSep "\n" (service: ''
-        auth ${concatStringsSep " " service.auth}
+      ${lib.concatMapStringsSep "\n" (service: ''
+        auth ${lib.concatStringsSep " " service.auth}
 
-        ${optionalString (cfg.denyPrivate)
+        ${lib.optionalString (cfg.denyPrivate)
         "deny * * ${optionalList cfg.privateRanges}"}
 
-        ${concatMapStringsSep "\n" (acl:
+        ${lib.concatMapStringsSep "\n" (acl:
           "${acl.rule} ${
-            concatMapStringsSep " " optionalList [
+            lib.concatMapStringsSep " " optionalList [
               acl.users
               acl.sources
               acl.targets
@@ -350,18 +349,18 @@ in {
 
         maxconn ${toString service.maxConnections}
 
-        ${optionalString (service.extraConfig != null) service.extraConfig}
+        ${lib.optionalString (service.extraConfig != null) service.extraConfig}
 
         ${service.type} -i${toString service.bindAddress} ${
-          optionalString (service.bindPort != null)
+          lib.optionalString (service.bindPort != null)
           "-p${toString service.bindPort}"
         } ${
-          optionalString (service.extraArguments != null) service.extraArguments
+          lib.optionalString (service.extraArguments != null) service.extraArguments
         }
 
         flush
       '') cfg.services}
-      ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
+      ${lib.optionalString (cfg.extraConfig != null) cfg.extraConfig}
     '');
     systemd.services."3proxy" = {
       description = "Tiny free proxy server";
@@ -377,5 +376,5 @@ in {
     };
   };
 
-  meta.maintainers = with maintainers; [ misuzu ];
+  meta.maintainers = with lib.maintainers; [ misuzu ];
 }
