From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] nixos/services.rspamd: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:07 +0000
Message-ID: <337799.patch.431538f1abd2@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/431538f1abd23faf14a2366148a188a7e14d7725
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rspamd.nix | 185 ++++++++++++-------------
 1 file changed, 91 insertions(+), 94 deletions(-)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 323339af97e9..ead1e135b43f 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -5,9 +5,6 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.rspamd;
@@ -18,38 +15,38 @@ let
     { options, config, ... }:
     {
       options = {
-        socket = mkOption {
-          type = types.str;
+        socket = lib.mkOption {
+          type = lib.types.str;
           example = "localhost:11333";
           description = ''
             Socket for this worker to listen on in a format acceptable by rspamd.
           '';
         };
-        mode = mkOption {
-          type = types.str;
+        mode = lib.mkOption {
+          type = lib.types.str;
           default = "0644";
           description = "Mode to set on unix socket";
         };
-        owner = mkOption {
-          type = types.str;
+        owner = lib.mkOption {
+          type = lib.types.str;
           default = "${cfg.user}";
           description = "Owner to set on unix socket";
         };
-        group = mkOption {
-          type = types.str;
+        group = lib.mkOption {
+          type = lib.types.str;
           default = "${cfg.group}";
           description = "Group to set on unix socket";
         };
-        rawEntry = mkOption {
-          type = types.str;
+        rawEntry = lib.mkOption {
+          type = lib.types.str;
           internal = true;
         };
       };
       config.rawEntry =
         let
-          maybeOption = option: optionalString options.${option}.isDefined " ${option}=${config.${option}}";
+          maybeOption = option: lib.optionalString options.${option}.isDefined " ${option}=${config.${option}}";
         in
-        if (!(hasPrefix "/" config.socket)) then
+        if (!(lib.hasPrefix "/" config.socket)) then
           "${config.socket}"
         else
           "${config.socket}${maybeOption "mode"}${maybeOption "owner"}${maybeOption "group"}";
@@ -61,19 +58,19 @@ let
     { name, options, ... }:
     {
       options = {
-        enable = mkOption {
-          type = types.nullOr types.bool;
+        enable = lib.mkOption {
+          type = lib.types.nullOr lib.types.bool;
           default = null;
           description = "Whether to run the rspamd worker.";
         };
-        name = mkOption {
-          type = types.nullOr types.str;
+        name = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = name;
           description = "Name of the worker";
         };
-        type = mkOption {
-          type = types.nullOr (
-            types.enum [
+        type = lib.mkOption {
+          type = lib.types.nullOr (
+            lib.types.enum [
               "normal"
               "controller"
               "fuzzy"
@@ -91,12 +88,12 @@ let
             let
               from = "services.rspamd.workers.\"${name}\".type";
               files = options.type.files;
-              warning = "The option `${from}` defined in ${showFiles files} has enum value `proxy` which has been renamed to `rspamd_proxy`";
+              warning = "The option `${from}` defined in ${lib.showFiles files} has enum value `proxy` which has been renamed to `rspamd_proxy`";
             in
             x: if x == "proxy" then traceWarning warning "rspamd_proxy" else x;
         };
-        bindSockets = mkOption {
-          type = types.listOf (types.either types.str (types.submodule bindSocketOpts));
+        bindSockets = lib.mkOption {
+          type = lib.types.listOf (lib.types.either lib.types.str (lib.types.submodule bindSocketOpts));
           default = [ ];
           description = ''
             List of sockets to listen, in format acceptable by rspamd
@@ -113,7 +110,7 @@ let
             value:
             map (
               each:
-              if (isString each) then
+              if (lib.isString each) then
                 if (isUnixSocket each) then
                   {
                     socket = each;
@@ -131,31 +128,31 @@ let
                 each
             ) value;
         };
-        count = mkOption {
-          type = types.nullOr types.int;
+        count = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
           default = null;
           description = ''
             Number of worker instances to run
           '';
         };
-        includes = mkOption {
-          type = types.listOf types.str;
+        includes = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [ ];
           description = ''
             List of files to include in configuration
           '';
         };
-        extraConfig = mkOption {
-          type = types.lines;
+        extraConfig = lib.mkOption {
+          type = lib.types.lines;
           default = "";
           description = "Additional entries to put verbatim into worker section of rspamd config file.";
         };
       };
       config =
-        mkIf (name == "normal" || name == "controller" || name == "fuzzy" || name == "rspamd_proxy")
+        lib.mkIf (name == "normal" || name == "controller" || name == "fuzzy" || name == "rspamd_proxy")
           {
-            type = mkDefault name;
-            includes = mkDefault [ "$CONFDIR/worker-${if name == "rspamd_proxy" then "proxy" else name}.inc" ];
+            type = lib.mkDefault name;
+            includes = lib.mkDefault [ "$CONFDIR/worker-${if name == "rspamd_proxy" then "proxy" else name}.inc" ];
             bindSockets =
               let
                 unixSocket = name: {
@@ -165,7 +162,7 @@ let
                   group = cfg.group;
                 };
               in
-              mkDefault (
+              lib.mkDefault (
                 if name == "normal" then
                   [ (unixSocket "rspamd") ]
                 else if name == "controller" then
@@ -178,11 +175,11 @@ let
           };
     };
 
-  isUnixSocket = socket: hasPrefix "/" (if (isString socket) then socket else socket.socket);
+  isUnixSocket = socket: lib.hasPrefix "/" (if (lib.isString socket) then socket else socket.socket);
 
   mkBindSockets =
     enabled: socks:
-    concatStringsSep "\n  " (flatten (map (each: "bind_socket = \"${each.rawEntry}\";") socks));
+    lib.concatStringsSep "\n  " (lib.flatten (map (each: "bind_socket = \"${each.rawEntry}\";") socks));
 
   rspamdConfFile = pkgs.writeText "rspamd.conf" ''
     .include "$CONFDIR/common.conf"
@@ -201,22 +198,22 @@ let
       .include(try=true; priority=10) "$LOCAL_CONFDIR/override.d/logging.inc"
     }
 
-    ${concatStringsSep "\n" (
-      mapAttrsToList (
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
         name: value:
         let
           includeName = if name == "rspamd_proxy" then "proxy" else name;
-          tryOverride = boolToString (value.extraConfig == "");
+          tryOverride = lib.boolToString (value.extraConfig == "");
         in
         ''
           worker "${value.type}" {
             type = "${value.type}";
-            ${optionalString (value.enable != null)
+            ${lib.optionalString (value.enable != null)
               "enabled = ${if value.enable != false then "yes" else "no"};"
             }
             ${mkBindSockets value.enable value.bindSockets}
-            ${optionalString (value.count != null) "count = ${toString value.count};"}
-            ${concatStringsSep "\n  " (map (each: ".include \"${each}\"") value.includes)}
+            ${lib.optionalString (value.count != null) "count = ${toString value.count};"}
+            ${lib.concatStringsSep "\n  " (map (each: ".include \"${each}\"") value.includes)}
             .include(try=true; priority=1,duplicate=merge) "$LOCAL_CONFDIR/local.d/worker-${includeName}.inc"
             .include(try=${tryOverride}; priority=10) "$LOCAL_CONFDIR/override.d/worker-${includeName}.inc"
           }
@@ -224,22 +221,22 @@ let
       ) cfg.workers
     )}
 
-    ${optionalString (cfg.extraConfig != "") ''
+    ${lib.optionalString (cfg.extraConfig != "") ''
       .include(priority=10) "$LOCAL_CONFDIR/override.d/extra-config.inc"
     ''}
   '';
 
-  filterFiles = files: filterAttrs (n: v: v.enable) files;
+  filterFiles = files: lib.filterAttrs (n: v: v.enable) files;
   rspamdDir = pkgs.linkFarm "etc-rspamd-dir" (
-    (mapAttrsToList (name: file: {
+    (lib.mapAttrsToList (name: file: {
       name = "local.d/${name}";
       path = file.source;
     }) (filterFiles cfg.locals))
-    ++ (mapAttrsToList (name: file: {
+    ++ (lib.mapAttrsToList (name: file: {
       name = "override.d/${name}";
       path = file.source;
     }) (filterFiles cfg.overrides))
-    ++ (optional (cfg.localLuaRules != null) {
+    ++ (lib.optional (cfg.localLuaRules != null) {
       name = "rspamd.local.lua";
       path = cfg.localLuaRules;
     })
@@ -256,8 +253,8 @@ let
     { name, config, ... }:
     {
       options = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether this file ${prefix} should be generated.  This
@@ -265,34 +262,34 @@ let
           '';
         };
 
-        text = mkOption {
+        text = lib.mkOption {
           default = null;
-          type = types.nullOr types.lines;
+          type = lib.types.nullOr lib.types.lines;
           description = "Text of the file.";
         };
 
-        source = mkOption {
-          type = types.path;
+        source = lib.mkOption {
+          type = lib.types.path;
           description = "Path of the source file.";
         };
       };
       config = {
-        source = mkIf (config.text != null) (
+        source = lib.mkIf (config.text != null) (
           let
             name' = "rspamd-${prefix}-" + baseNameOf name;
           in
-          mkDefault (pkgs.writeText name' config.text)
+          lib.mkDefault (pkgs.writeText name' config.text)
         );
       };
     };
 
   configOverrides =
-    (mapAttrs' (
+    (lib.mapAttrs' (
       n: v:
-      nameValuePair "worker-${if n == "rspamd_proxy" then "proxy" else n}.inc" {
+      lib.nameValuePair "worker-${if n == "rspamd_proxy" then "proxy" else n}.inc" {
         text = v.extraConfig;
       }
-    ) (filterAttrs (n: v: v.extraConfig != "") cfg.workers))
+    ) (lib.filterAttrs (n: v: v.extraConfig != "") cfg.workers))
     // (lib.optionalAttrs (cfg.extraConfig != "") {
       "extra-config.inc".text = cfg.extraConfig;
     });
@@ -305,51 +302,51 @@ in
 
     services.rspamd = {
 
-      enable = mkEnableOption "rspamd, the Rapid spam filtering system";
+      enable = lib.mkEnableOption "rspamd, the Rapid spam filtering system";
 
-      debug = mkOption {
-        type = types.bool;
+      debug = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to run the rspamd daemon in debug mode.";
       };
 
-      locals = mkOption {
-        type = with types; attrsOf (submodule (configFileModule "locals"));
+      locals = lib.mkOption {
+        type = with lib.types; attrsOf (submodule (configFileModule "locals"));
         default = { };
         description = ''
           Local configuration files, written into {file}`/etc/rspamd/local.d/{name}`.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           { "redis.conf".source = "/nix/store/.../etc/dir/redis.conf";
             "arc.conf".text = "allow_envfrom_empty = true;";
           }
         '';
       };
 
-      overrides = mkOption {
-        type = with types; attrsOf (submodule (configFileModule "overrides"));
+      overrides = lib.mkOption {
+        type = with lib.types; attrsOf (submodule (configFileModule "overrides"));
         default = { };
         description = ''
           Overridden configuration files, written into {file}`/etc/rspamd/override.d/{name}`.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           { "redis.conf".source = "/nix/store/.../etc/dir/redis.conf";
             "arc.conf".text = "allow_envfrom_empty = true;";
           }
         '';
       };
 
-      localLuaRules = mkOption {
+      localLuaRules = lib.mkOption {
         default = null;
-        type = types.nullOr types.path;
+        type = lib.types.nullOr lib.types.path;
         description = ''
           Path of file to link to {file}`/etc/rspamd/rspamd.local.lua` for local
           rules written in Lua
         '';
       };
 
-      workers = mkOption {
-        type = with types; attrsOf (submodule workerOpts);
+      workers = lib.mkOption {
+        type = with lib.types; attrsOf (submodule workerOpts);
         description = ''
           Attribute set of workers to start.
         '';
@@ -357,7 +354,7 @@ in
           normal = { };
           controller = { };
         };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             normal = {
               includes = [ "$CONFDIR/worker-normal.inc" ];
@@ -376,8 +373,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra configuration to add at the end of the rspamd configuration
@@ -385,16 +382,16 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "rspamd";
         description = ''
           User to use when no root privileges are required.
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "rspamd";
         description = ''
           Group to use when no root privileges are required.
@@ -402,15 +399,15 @@ in
       };
 
       postfix = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = "Add rspamd milter to postfix main.conf";
         };
 
-        config = mkOption {
+        config = lib.mkOption {
           type =
-            with types;
+            with lib.types;
             attrsOf (oneOf [
               bool
               str
@@ -430,9 +427,9 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.rspamd.overrides = configOverrides;
-    services.rspamd.workers = mkIf cfg.postfix.enable {
+    services.rspamd.workers = lib.mkIf cfg.postfix.enable {
       controller = { };
       rspamd_proxy = {
         bindSockets = [
@@ -451,9 +448,9 @@ in
         '';
       };
     };
-    services.postfix.config = mkIf cfg.postfix.enable cfg.postfix.config;
+    services.postfix.config = lib.mkIf cfg.postfix.enable cfg.postfix.config;
 
-    systemd.services.postfix = mkIf cfg.postfix.enable {
+    systemd.services.postfix = lib.mkIf cfg.postfix.enable {
       serviceConfig.SupplementaryGroups = [ postfixCfg.group ];
     };
 
@@ -480,12 +477,12 @@ in
       restartTriggers = [ rspamdDir ];
 
       serviceConfig = {
-        ExecStart = "${pkgs.rspamd}/bin/rspamd ${optionalString cfg.debug "-d"} -c /etc/rspamd/rspamd.conf -f";
+        ExecStart = "${pkgs.rspamd}/bin/rspamd ${lib.optionalString cfg.debug "-d"} -c /etc/rspamd/rspamd.conf -f";
         Restart = "always";
 
         User = "${cfg.user}";
         Group = "${cfg.group}";
-        SupplementaryGroups = mkIf cfg.postfix.enable [ postfixCfg.group ];
+        SupplementaryGroups = lib.mkIf cfg.postfix.enable [ postfixCfg.group ];
 
         RuntimeDirectory = "rspamd";
         RuntimeDirectoryMode = "0755";
@@ -526,20 +523,20 @@ in
     };
   };
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "rspamd"
       "socketActivation"
     ] "Socket activation never worked correctly and could at this time not be fixed and so was removed")
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "services" "rspamd" "bindSocket" ]
       [ "services" "rspamd" "workers" "normal" "bindSockets" ]
     )
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "services" "rspamd" "bindUISocket" ]
       [ "services" "rspamd" "workers" "controller" "bindSockets" ]
     )
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "rmilter"
     ] "Use services.rspamd.* instead to set up milter service")
