From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/53] nixos/services.privoxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:42:04 +0000
Message-ID: <361256.patch.20ae9f494f7d@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/20ae9f494f7d8adfb2aa3d526f847913e7a6c573
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/privoxy.nix | 89 +++++++++----------
 1 file changed, 43 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index 145eee919736..f18b6fb50e8c 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -4,24 +4,21 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.privoxy;
 
   serialise =
     name: val:
-    if isList val then
-      concatMapStrings (serialise name) val
-    else if isBool val then
+    if lib.isList val then
+      lib.concatMapStrings (serialise name) val
+    else if lib.isBool val then
       serialise name (if val then "1" else "0")
     else
       "${name} ${toString val}\n";
 
   configType =
-    with types;
+    with lib.types;
     let
       atom = oneOf [
         int
@@ -39,18 +36,18 @@ let
       '';
     };
 
-  ageType = types.str // {
-    check = x: isString x && (builtins.match "([0-9]+([smhdw]|min|ms|us)*)+" x != null);
+  ageType = lib.types.str // {
+    check = x: lib.isString x && (builtins.match "([0-9]+([smhdw]|min|ms|us)*)+" x != null);
     description = "tmpfiles.d(5) age format";
   };
 
   configFile = pkgs.writeText "privoxy.conf" (
-    concatStrings (
+    lib.concatStrings (
       # Relative paths in some options are relative to confdir. Privoxy seems
       # to parse the options in order of appearance, so this must come first.
       # Nix however doesn't preserve the order in attrsets, so we have to
       # hardcode confdir here.
-      [ "confdir ${pkgs.privoxy}/etc\n" ] ++ mapAttrsToList serialise cfg.settings
+      [ "confdir ${pkgs.privoxy}/etc\n" ] ++ lib.mapAttrsToList serialise cfg.settings
     )
   );
 
@@ -68,10 +65,10 @@ in
 
   options.services.privoxy = {
 
-    enable = mkEnableOption "Privoxy, non-caching filtering proxy";
+    enable = lib.mkEnableOption "Privoxy, non-caching filtering proxy";
 
-    enableTor = mkOption {
-      type = types.bool;
+    enableTor = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to configure Privoxy to use Tor's faster SOCKS port,
@@ -79,8 +76,8 @@ in
       '';
     };
 
-    inspectHttps = mkOption {
-      type = types.bool;
+    inspectHttps = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to configure Privoxy to inspect HTTPS requests, meaning all
@@ -100,7 +97,7 @@ in
       '';
     };
 
-    certsLifetime = mkOption {
+    certsLifetime = lib.mkOption {
       type = ageType;
       default = "10d";
       example = "12h";
@@ -120,8 +117,8 @@ in
       '';
     };
 
-    userActions = mkOption {
-      type = types.lines;
+    userActions = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Actions to be included in a `user.action` file. This
@@ -130,8 +127,8 @@ in
       '';
     };
 
-    userFilters = mkOption {
-      type = types.lines;
+    userFilters = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Filters to be included in a `user.filter` file. This
@@ -140,28 +137,28 @@ in
       '';
     };
 
-    settings = mkOption {
-      type = types.submodule {
+    settings = lib.mkOption {
+      type = lib.types.submodule {
         freeformType = configType;
 
-        options.listen-address = mkOption {
-          type = types.str;
+        options.listen-address = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1:8118";
           description = "Pair of address:port the proxy server is listening to.";
         };
 
-        options.enable-edit-actions = mkOption {
-          type = types.bool;
+        options.enable-edit-actions = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = "Whether the web-based actions file editor may be used.";
         };
 
-        options.actionsfile = mkOption {
-          type = types.listOf types.str;
+        options.actionsfile = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           # This must come after all other entries, in order to override the
           # other actions/filters installed by Privoxy or the user.
           apply =
-            x: x ++ optional (cfg.userActions != "") (toString (pkgs.writeText "user.actions" cfg.userActions));
+            x: x ++ lib.optional (cfg.userActions != "") (toString (pkgs.writeText "user.actions" cfg.userActions));
           default = [
             "match-all.action"
             "default.action"
@@ -172,11 +169,11 @@ in
           '';
         };
 
-        options.filterfile = mkOption {
-          type = types.listOf types.str;
+        options.filterfile = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [ "default.filter" ];
           apply =
-            x: x ++ optional (cfg.userFilters != "") (toString (pkgs.writeText "user.filter" cfg.userFilters));
+            x: x ++ lib.optional (cfg.userFilters != "") (toString (pkgs.writeText "user.filter" cfg.userFilters));
           description = ''
             List of paths to Privoxy filter files. These paths may either be
             absolute or relative to the privoxy configuration directory.
@@ -184,7 +181,7 @@ in
         };
       };
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         { # Listen on IPv6 only
           listen-address = "[::]:8118";
 
@@ -215,7 +212,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.privoxy = {
       description = "Privoxy daemon user";
@@ -225,7 +222,7 @@ in
 
     users.groups.privoxy = { };
 
-    systemd.tmpfiles.rules = optional cfg.inspectHttps "d ${cfg.settings.certificate-directory} 0770 privoxy privoxy ${cfg.certsLifetime}";
+    systemd.tmpfiles.rules = lib.optional cfg.inspectHttps "d ${cfg.settings.certificate-directory} 0770 privoxy privoxy ${cfg.certsLifetime}";
 
     systemd.services.privoxy = {
       description = "Filtering web proxy";
@@ -243,7 +240,7 @@ in
         ProtectHome = true;
         ProtectSystem = "full";
       };
-      unitConfig = mkIf cfg.inspectHttps {
+      unitConfig = lib.mkIf cfg.inspectHttps {
         ConditionPathExists = with cfg.settings; [
           ca-cert-file
           ca-key-file
@@ -251,7 +248,7 @@ in
       };
     };
 
-    services.tor.settings.SOCKSPort = mkIf cfg.enableTor [
+    services.tor.settings.SOCKSPort = lib.mkIf cfg.enableTor [
       # Route HTTP traffic over a faster port (without IsolateDestAddr).
       {
         addr = "127.0.0.1";
@@ -269,16 +266,16 @@ in
         actionsfile = [
           "match-all.action"
           "default.action"
-        ] ++ optional cfg.inspectHttps (toString inspectAction);
+        ] ++ lib.optional cfg.inspectHttps (toString inspectAction);
       }
-      // (optionalAttrs cfg.enableTor {
+      // (lib.optionalAttrs cfg.enableTor {
         forward-socks5 = "/ 127.0.0.1:9063 .";
         toggle = true;
         enable-remote-toggle = false;
         enable-edit-actions = false;
         enable-remote-http-toggle = false;
       })
-      // (optionalAttrs cfg.inspectHttps {
+      // (lib.optionalAttrs cfg.inspectHttps {
         # This allows setting absolute key/crt paths
         ca-directory = "/var/empty";
         certificate-directory = "/run/privoxy/certs";
@@ -302,11 +299,11 @@ in
       ];
     in
     [
-      (mkRenamedOptionModule (top "enableEditActions") (setting "enable-edit-actions"))
-      (mkRenamedOptionModule (top "listenAddress") (setting "listen-address"))
-      (mkRenamedOptionModule (top "actionsFiles") (setting "actionsfile"))
-      (mkRenamedOptionModule (top "filterFiles") (setting "filterfile"))
-      (mkRemovedOptionModule (top "extraConfig") ''
+      (lib.mkRenamedOptionModule (top "enableEditActions") (setting "enable-edit-actions"))
+      (lib.mkRenamedOptionModule (top "listenAddress") (setting "listen-address"))
+      (lib.mkRenamedOptionModule (top "actionsFiles") (setting "actionsfile"))
+      (lib.mkRenamedOptionModule (top "filterFiles") (setting "filterfile"))
+      (lib.mkRemovedOptionModule (top "extraConfig") ''
         Use services.privoxy.settings instead.
         This is part of the general move to use structured settings instead of raw
         text for config as introduced by RFC0042:
