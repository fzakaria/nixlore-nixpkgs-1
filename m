From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] nixos/services.unbound: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:26 +0000
Message-ID: <361257.patch.8c8a87e5afac@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/8c8a87e5aface6e40f58d3cbe4a7fa3af78b97f1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 116 +++++++++---------
 1 file changed, 57 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 7786f6a8d4d5..c8ee635247ed 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.unbound;
 
@@ -10,23 +8,23 @@ let
 
   toConf = indent: n: v:
     if builtins.isFloat v then (toOption indent n (builtins.toJSON v))
-    else if isInt v       then (toOption indent n (toString v))
-    else if isBool v      then (toOption indent n (yesOrNo v))
-    else if isString v    then (toOption indent n v)
-    else if isList v      then (concatMapStringsSep "\n" (toConf indent n) v)
-    else if isAttrs v     then (concatStringsSep "\n" (
+    else if lib.isInt v       then (toOption indent n (toString v))
+    else if lib.isBool v      then (toOption indent n (yesOrNo v))
+    else if lib.isString v    then (toOption indent n v)
+    else if lib.isList v      then (lib.concatMapStringsSep "\n" (toConf indent n) v)
+    else if lib.isAttrs v     then (lib.concatStringsSep "\n" (
                                   ["${indent}${n}:"] ++ (
-                                    mapAttrsToList (toConf "${indent}  ") v
+                                    lib.mapAttrsToList (toConf "${indent}  ") v
                                   )
                                 ))
-    else throw (traceSeq v "services.unbound.settings: unexpected type");
+    else throw (lib.traceSeq v "services.unbound.settings: unexpected type");
 
-  confNoServer = concatStringsSep "\n" ((mapAttrsToList (toConf "") (builtins.removeAttrs cfg.settings [ "server" ])) ++ [""]);
-  confServer = concatStringsSep "\n" (mapAttrsToList (toConf "  ") (builtins.removeAttrs cfg.settings.server [ "define-tag" ]));
+  confNoServer = lib.concatStringsSep "\n" ((lib.mapAttrsToList (toConf "") (builtins.removeAttrs cfg.settings [ "server" ])) ++ [""]);
+  confServer = lib.concatStringsSep "\n" (lib.mapAttrsToList (toConf "  ") (builtins.removeAttrs cfg.settings.server [ "define-tag" ]));
 
   confFileUnchecked = pkgs.writeText "unbound.conf" ''
     server:
-    ${optionalString (cfg.settings.server.define-tag != "") (toOption "  " "define-tag" cfg.settings.server.define-tag)}
+    ${lib.optionalString (cfg.settings.server.define-tag != "") (toOption "  " "define-tag" cfg.settings.server.define-tag)}
     ${confServer}
     ${confNoServer}
   '';
@@ -54,30 +52,30 @@ in {
   options = {
     services.unbound = {
 
-      enable = mkEnableOption "Unbound domain name server";
+      enable = lib.mkEnableOption "Unbound domain name server";
 
-      package = mkPackageOption pkgs "unbound-with-systemd" { };
+      package = lib.mkPackageOption pkgs "unbound-with-systemd" { };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "unbound";
         description = "User account under which unbound runs.";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "unbound";
         description = "Group under which unbound runs.";
       };
 
-      stateDir = mkOption {
-        type = types.path;
+      stateDir = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/unbound";
         description = "Directory holding all state for unbound to run.";
       };
 
-      checkconf = mkOption {
-        type = types.bool;
+      checkconf = lib.mkOption {
+        type = lib.types.bool;
         default = !cfg.settings ? include && !cfg.settings ? remote-control;
         defaultText = "!services.unbound.settings ? include && !services.unbound.settings ? remote-control";
         description = ''
@@ -88,8 +86,8 @@ in {
         '';
       };
 
-      resolveLocalQueries = mkOption {
-        type = types.bool;
+      resolveLocalQueries = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether unbound should resolve local queries (i.e. add 127.0.0.1 to
@@ -97,19 +95,19 @@ in {
         '';
       };
 
-      enableRootTrustAnchor = mkOption {
+      enableRootTrustAnchor = lib.mkOption {
         default = true;
-        type = types.bool;
+        type = lib.types.bool;
         description = "Use and update root trust anchor for DNSSEC validation.";
       };
 
-      localControlSocketPath = mkOption {
+      localControlSocketPath = lib.mkOption {
         default = null;
         # FIXME: What is the proper type here so users can specify strings,
         # paths and null?
         # My guess would be `types.nullOr (types.either types.str types.path)`
         # but I haven't verified yet.
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         example = "/run/unbound/unbound.ctl";
         description = ''
           When not set to `null` this option defines the path
@@ -125,9 +123,9 @@ in {
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         default = {};
-        type = with types; submodule {
+        type = with lib.types; submodule {
 
           freeformType = let
             validSettingsPrimitiveTypes = oneOf [ int str bool float ];
@@ -143,14 +141,14 @@ in {
             };
 
           options = {
-            remote-control.control-enable = mkOption {
+            remote-control.control-enable = lib.mkOption {
               type = bool;
               default = false;
               internal = true;
             };
           };
         };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             server = {
               interface = [ "127.0.0.1" ];
@@ -182,33 +180,33 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.unbound.settings = {
       server = {
-        directory = mkDefault cfg.stateDir;
+        directory = lib.mkDefault cfg.stateDir;
         username = ''""'';
         chroot = ''""'';
         pidfile = ''""'';
         # when running under systemd there is no need to daemonize
         do-daemonize = false;
-        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
-        access-control = mkDefault ([ "127.0.0.0/8 allow" ] ++ (optional config.networking.enableIPv6 "::1/128 allow"));
-        auto-trust-anchor-file = mkIf cfg.enableRootTrustAnchor rootTrustAnchorFile;
-        tls-cert-bundle = mkDefault "/etc/ssl/certs/ca-certificates.crt";
+        interface = lib.mkDefault ([ "127.0.0.1" ] ++ (lib.optional config.networking.enableIPv6 "::1"));
+        access-control = lib.mkDefault ([ "127.0.0.0/8 allow" ] ++ (lib.optional config.networking.enableIPv6 "::1/128 allow"));
+        auto-trust-anchor-file = lib.mkIf cfg.enableRootTrustAnchor rootTrustAnchorFile;
+        tls-cert-bundle = lib.mkDefault "/etc/ssl/certs/ca-certificates.crt";
         # prevent race conditions on system startup when interfaces are not yet
         # configured
-        ip-freebind = mkDefault true;
-        define-tag = mkDefault "";
+        ip-freebind = lib.mkDefault true;
+        define-tag = lib.mkDefault "";
       };
       remote-control = {
-        control-enable = mkDefault false;
-        control-interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
-        server-key-file = mkDefault "${cfg.stateDir}/unbound_server.key";
-        server-cert-file = mkDefault "${cfg.stateDir}/unbound_server.pem";
-        control-key-file = mkDefault "${cfg.stateDir}/unbound_control.key";
-        control-cert-file = mkDefault "${cfg.stateDir}/unbound_control.pem";
-      } // optionalAttrs (cfg.localControlSocketPath != null) {
+        control-enable = lib.mkDefault false;
+        control-interface = lib.mkDefault ([ "127.0.0.1" ] ++ (lib.optional config.networking.enableIPv6 "::1"));
+        server-key-file = lib.mkDefault "${cfg.stateDir}/unbound_server.key";
+        server-cert-file = lib.mkDefault "${cfg.stateDir}/unbound_server.pem";
+        control-key-file = lib.mkDefault "${cfg.stateDir}/unbound_control.key";
+        control-cert-file = lib.mkDefault "${cfg.stateDir}/unbound_control.pem";
+      } // lib.optionalAttrs (cfg.localControlSocketPath != null) {
         control-enable = true;
         control-interface = cfg.localControlSocketPath;
       };
@@ -216,7 +214,7 @@ in {
 
     environment.systemPackages = [ cfg.package ];
 
-    users.users = mkIf (cfg.user == "unbound") {
+    users.users = lib.mkIf (cfg.user == "unbound") {
       unbound = {
         description = "unbound daemon user";
         isSystemUser = true;
@@ -224,13 +222,13 @@ in {
       };
     };
 
-    users.groups = mkIf (cfg.group == "unbound") {
+    users.groups = lib.mkIf (cfg.group == "unbound") {
       unbound = {};
     };
 
-    networking = mkIf cfg.resolveLocalQueries {
+    networking = lib.mkIf cfg.resolveLocalQueries {
       resolvconf = {
-        useLocalResolver = mkDefault true;
+        useLocalResolver = lib.mkDefault true;
       };
     };
 
@@ -242,13 +240,13 @@ in {
       before = [ "nss-lookup.target" ];
       wantedBy = [ "multi-user.target" "nss-lookup.target" ];
 
-      path = mkIf cfg.settings.remote-control.control-enable [ pkgs.openssl ];
+      path = lib.mkIf cfg.settings.remote-control.control-enable [ pkgs.openssl ];
 
       preStart = ''
-        ${optionalString cfg.enableRootTrustAnchor ''
+        ${lib.optionalString cfg.enableRootTrustAnchor ''
           ${cfg.package}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
         ''}
-        ${optionalString cfg.settings.remote-control.control-enable ''
+        ${lib.optionalString cfg.settings.remote-control.control-enable ''
           ${cfg.package}/bin/unbound-control-setup -d ${cfg.stateDir}
         ''}
       '';
@@ -310,11 +308,11 @@ in {
   };
 
   imports = [
-    (mkRenamedOptionModule [ "services" "unbound" "interfaces" ] [ "services" "unbound" "settings" "server" "interface" ])
-    (mkChangedOptionModule [ "services" "unbound" "allowedAccess" ] [ "services" "unbound" "settings" "server" "access-control" ] (
-      config: map (value: "${value} allow") (getAttrFromPath [ "services" "unbound" "allowedAccess" ] config)
+    (lib.mkRenamedOptionModule [ "services" "unbound" "interfaces" ] [ "services" "unbound" "settings" "server" "interface" ])
+    (lib.mkChangedOptionModule [ "services" "unbound" "allowedAccess" ] [ "services" "unbound" "settings" "server" "access-control" ] (
+      config: map (value: "${value} allow") (lib.getAttrFromPath [ "services" "unbound" "allowedAccess" ] config)
     ))
-    (mkRemovedOptionModule [ "services" "unbound" "forwardAddresses" ] ''
+    (lib.mkRemovedOptionModule [ "services" "unbound" "forwardAddresses" ] ''
       Add a new setting:
       services.unbound.settings.forward-zone = [{
         name = ".";
@@ -323,7 +321,7 @@ in {
       If any of those addresses are local addresses (127.0.0.1 or ::1), you must
       also set services.unbound.settings.server.do-not-query-localhost to false.
     '')
-    (mkRemovedOptionModule [ "services" "unbound" "extraConfig" ] ''
+    (lib.mkRemovedOptionModule [ "services" "unbound" "extraConfig" ] ''
       You can use services.unbound.settings to add any configuration you want.
     '')
   ];
