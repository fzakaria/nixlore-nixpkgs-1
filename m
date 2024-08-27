From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/56] nixos/services.znc: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:03 +0000
Message-ID: <337780.patch.e78c8419521e@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/e78c8419521ed982c364ce09357e01d6c8cd8f94
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/znc/default.nix       | 89 ++++++++---------
 .../services/networking/znc/options.nix       | 99 +++++++++----------
 2 files changed, 91 insertions(+), 97 deletions(-)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 1a5793ee0ff5..46ce1f2bc089 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ...}:
-
-with lib;
-
 let
 
   cfg = config.services.znc;
@@ -13,25 +10,25 @@ let
     paths = cfg.modulePackages;
   };
 
-  listenerPorts = concatMap (l: optional (l ? Port) l.Port)
-    (attrValues (cfg.config.Listener or {}));
+  listenerPorts = lib.concatMap (l: lib.optional (l ? Port) l.Port)
+    (lib.attrValues (cfg.config.Listener or {}));
 
   # Converts the config option to a string
   semanticString = let
 
-      sortedAttrs = set: sort (l: r:
+      sortedAttrs = set: lib.sort (l: r:
         if l == "extraConfig" then false # Always put extraConfig last
-        else if isAttrs set.${l} == isAttrs set.${r} then l < r
-        else isAttrs set.${r} # Attrsets should be last, makes for a nice config
+        else if lib.isAttrs set.${l} == lib.isAttrs set.${r} then l < r
+        else lib.isAttrs set.${r} # Attrsets should be last, makes for a nice config
         # This last case occurs when any side (but not both) is an attrset
         # The order of these is correct when the attrset is on the right
         # which we're just returning
-      ) (attrNames set);
+      ) (lib.attrNames set);
 
       # Specifies an attrset that encodes the value according to its type
       encode = name: value: {
           null = [];
-          bool = [ "${name} = ${boolToString value}" ];
+          bool = [ "${name} = ${lib.boolToString value}" ];
           int = [ "${name} = ${toString value}" ];
 
           # extraConfig should be inserted verbatim
@@ -40,28 +37,28 @@ let
           # Values like `Foo = [ "bar" "baz" ];` should be transformed into
           #   Foo=bar
           #   Foo=baz
-          list = concatMap (encode name) value;
+          list = lib.concatMap (encode name) value;
 
           # Values like `Foo = { bar = { Baz = "baz"; Qux = "qux"; Florps = null; }; };` should be transmed into
           #   <Foo bar>
           #     Baz=baz
           #     Qux=qux
           #   </Foo>
-          set = concatMap (subname: optionals (value.${subname} != null) ([
+          set = lib.concatMap (subname: lib.optionals (value.${subname} != null) ([
               "<${name} ${subname}>"
             ] ++ map (line: "\t${line}") (toLines value.${subname}) ++ [
               "</${name}>"
-            ])) (filter (v: v != null) (attrNames value));
+            ])) (lib.filter (v: v != null) (lib.attrNames value));
 
         }.${builtins.typeOf value};
 
       # One level "above" encode, acts upon a set and uses encode on each name,value pair
-      toLines = set: concatMap (name: encode name set.${name}) (sortedAttrs set);
+      toLines = set: lib.concatMap (name: encode name set.${name}) (sortedAttrs set);
 
     in
-      concatStringsSep "\n" (toLines cfg.config);
+      lib.concatStringsSep "\n" (toLines cfg.config);
 
-  semanticTypes = with types; rec {
+  semanticTypes = with lib.types; rec {
     zncAtom = nullOr (oneOf [ int bool str ]);
     zncAttr = attrsOf (nullOr zncConf);
     zncAll = oneOf [ zncAtom (listOf zncAtom) zncAttr ];
@@ -81,39 +78,39 @@ in
 
   options = {
     services.znc = {
-      enable = mkEnableOption "ZNC";
+      enable = lib.mkEnableOption "ZNC";
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "znc";
         example = "john";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           The name of an existing user account to use to own the ZNC server
           process. If not specified, a default user will be created.
         '';
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = defaultUser;
         example = "users";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Group to own the ZNC process.
         '';
       };
 
-      dataDir = mkOption {
+      dataDir = lib.mkOption {
         default = "/var/lib/znc";
         example = "/home/john/.znc";
-        type = types.path;
+        type = lib.types.path;
         description = ''
           The state directory for ZNC. The config and the modules will be linked
           to from this directory as well.
         '';
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open ports in the firewall for ZNC. Does work with
@@ -122,10 +119,10 @@ in
         '';
       };
 
-      config = mkOption {
+      config = lib.mkOption {
         type = semanticTypes.zncConf;
         default = {};
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             LoadModule = [ "webadmin" "adminlog" ];
             User.paul = {
@@ -174,9 +171,9 @@ in
         '';
       };
 
-      configFile = mkOption {
-        type = types.path;
-        example = literalExpression "~/.znc/configs/znc.conf";
+      configFile = lib.mkOption {
+        type = lib.types.path;
+        example = lib.literalExpression "~/.znc/configs/znc.conf";
         description = ''
           Configuration file for ZNC. It is recommended to use the
           {option}`config` option instead.
@@ -187,18 +184,18 @@ in
         '';
       };
 
-      modulePackages = mkOption {
-        type = types.listOf types.package;
+      modulePackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [ ];
-        example = literalExpression "[ pkgs.zncModules.fish pkgs.zncModules.push ]";
+        example = lib.literalExpression "[ pkgs.zncModules.fish pkgs.zncModules.push ]";
         description = ''
           A list of global znc module packages to add to znc.
         '';
       };
 
-      mutable = mkOption {
+      mutable = lib.mkOption {
         default = true; # TODO: Default to true when config is set, make sure to not delete the old config if present
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Indicates whether to allow the contents of the
           `dataDir` directory to be changed by the user at
@@ -213,10 +210,10 @@ in
         '';
       };
 
-      extraFlags = mkOption {
+      extraFlags = lib.mkOption {
         default = [ ];
         example = [ "--debug" ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         description = ''
           Extra arguments to use for executing znc.
         '';
@@ -227,18 +224,18 @@ in
 
   ###### Implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.znc = {
-      configFile = mkDefault (pkgs.writeText "znc-generated.conf" semanticString);
+      configFile = lib.mkDefault (pkgs.writeText "znc-generated.conf" semanticString);
       config = {
         Version = lib.getVersion pkgs.znc;
-        Listener.l.Port = mkDefault 5000;
-        Listener.l.SSL = mkDefault true;
+        Listener.l.Port = lib.mkDefault 5000;
+        Listener.l.SSL = lib.mkDefault true;
       };
     };
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall listenerPorts;
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall listenerPorts;
 
     systemd.services.znc = {
       description = "ZNC Server";
@@ -249,7 +246,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         Restart = "always";
-        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${escapeShellArgs cfg.extraFlags}";
+        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${lib.escapeShellArgs cfg.extraFlags}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
         # Hardening
@@ -285,7 +282,7 @@ in
         mkdir -p ${cfg.dataDir}/configs
 
         # If mutable, regenerate conf file every time.
-        ${optionalString (!cfg.mutable) ''
+        ${lib.optionalString (!cfg.mutable) ''
           echo "znc is set to be system-managed. Now deleting old znc.conf file to be regenerated."
           rm -f ${cfg.dataDir}/configs/znc.conf
         ''}
@@ -308,7 +305,7 @@ in
       '';
     };
 
-    users.users = optionalAttrs (cfg.user == defaultUser) {
+    users.users = lib.optionalAttrs (cfg.user == defaultUser) {
       ${defaultUser} =
         { description = "ZNC server daemon owner";
           group = defaultUser;
@@ -318,7 +315,7 @@ in
         };
       };
 
-    users.groups = optionalAttrs (cfg.user == defaultUser) {
+    users.groups = lib.optionalAttrs (cfg.user == defaultUser) {
       ${defaultUser} =
         { gid = config.ids.gids.znc;
           members = [ defaultUser ];
diff --git a/nixos/modules/services/networking/znc/options.nix b/nixos/modules/services/networking/znc/options.nix
index a96a48cf8996..5c3e5d4c991d 100644
--- a/nixos/modules/services/networking/znc/options.nix
+++ b/nixos/modules/services/networking/znc/options.nix
@@ -1,7 +1,4 @@
 { lib, config, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.znc;
@@ -9,49 +6,49 @@ let
   networkOpts = {
     options = {
 
-      server = mkOption {
-        type = types.str;
+      server = lib.mkOption {
+        type = lib.types.str;
         example = "irc.libera.chat";
         description = ''
           IRC server address.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 6697;
         description = ''
           IRC server port.
         '';
       };
 
-      password = mkOption {
-        type = types.str;
+      password = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           IRC server password, such as for a Slack gateway.
         '';
       };
 
-      useSSL = mkOption {
-        type = types.bool;
+      useSSL = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to use SSL to connect to the IRC server.
         '';
       };
 
-      modules = mkOption {
-        type = types.listOf types.str;
+      modules = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "simple_away" ];
-        example = literalExpression ''[ "simple_away" "sasl" ]'';
+        example = lib.literalExpression ''[ "simple_away" "sasl" ]'';
         description = ''
           ZNC network modules to load.
         '';
       };
 
-      channels = mkOption {
-        type = types.listOf types.str;
+      channels = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "nixos" ];
         description = ''
@@ -59,17 +56,17 @@ let
         '';
       };
 
-      hasBitlbeeControlChannel = mkOption {
-        type = types.bool;
+      hasBitlbeeControlChannel = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to add the special Bitlbee operations channel.
         '';
       };
 
-      extraConf = mkOption {
+      extraConf = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         example = ''
           Encoding = ^UTF-8
           FloodBurst = 4
@@ -94,9 +91,9 @@ in
   options = {
     services.znc = {
 
-      useLegacyConfig = mkOption {
+      useLegacyConfig = lib.mkOption {
         default = true;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to propagate the legacy options under
           {option}`services.znc.confOptions.*` to the znc config. If this
@@ -114,8 +111,8 @@ in
       };
 
       confOptions = {
-        modules = mkOption {
-          type = types.listOf types.str;
+        modules = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [
             "webadmin"
             "adminlog"
@@ -131,8 +128,8 @@ in
           '';
         };
 
-        userModules = mkOption {
-          type = types.listOf types.str;
+        userModules = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = [
             "chansaver"
             "controlpanel"
@@ -148,22 +145,22 @@ in
           '';
         };
 
-        userName = mkOption {
+        userName = lib.mkOption {
           default = "znc";
           example = "johntron";
-          type = types.str;
+          type = lib.types.str;
           description = ''
             The user name used to log in to the ZNC web admin interface.
           '';
         };
 
-        networks = mkOption {
+        networks = lib.mkOption {
           default = { };
-          type = with types; attrsOf (submodule networkOpts);
+          type = with lib.types; attrsOf (submodule networkOpts);
           description = ''
             IRC networks to connect the user to.
           '';
-          example = literalExpression ''
+          example = lib.literalExpression ''
             {
               "libera" = {
                 server = "irc.libera.chat";
@@ -175,16 +172,16 @@ in
           '';
         };
 
-        nick = mkOption {
+        nick = lib.mkOption {
           default = "znc-user";
           example = "john";
-          type = types.str;
+          type = lib.types.str;
           description = ''
             The IRC nick.
           '';
         };
 
-        passBlock = mkOption {
+        passBlock = lib.mkOption {
           example = ''
             &lt;Pass password&gt;
                Method = sha256
@@ -192,7 +189,7 @@ in
                Salt = l5Xryew4g*!oa(ECfX2o
             &lt;/Pass&gt;
           '';
-          type = types.str;
+          type = lib.types.str;
           description = ''
             Generate with {command}`nix-shell -p znc --command "znc --makepass"`.
             This is the password used to log in to the ZNC web admin interface.
@@ -202,25 +199,25 @@ in
           '';
         };
 
-        port = mkOption {
+        port = lib.mkOption {
           default = 5000;
-          type = types.port;
+          type = lib.types.port;
           description = ''
             Specifies the port on which to listen.
           '';
         };
 
-        useSSL = mkOption {
+        useSSL = lib.mkOption {
           default = true;
-          type = types.bool;
+          type = lib.types.bool;
           description = ''
             Indicates whether the ZNC server should use SSL when listening on
             the specified port. A self-signed certificate will be generated.
           '';
         };
 
-        uriPrefix = mkOption {
-          type = types.nullOr types.str;
+        uriPrefix = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           example = "/znc/";
           description = ''
@@ -229,9 +226,9 @@ in
           '';
         };
 
-        extraZncConf = mkOption {
+        extraZncConf = lib.mkOption {
           default = "";
-          type = types.lines;
+          type = lib.types.lines;
           description = ''
             Extra config to `znc.conf` file.
           '';
@@ -241,13 +238,13 @@ in
     };
   };
 
-  config = mkIf cfg.useLegacyConfig {
+  config = lib.mkIf cfg.useLegacyConfig {
 
     services.znc.config =
       let
         c = cfg.confOptions;
         # defaults here should override defaults set in the non-legacy part
-        mkDefault = mkOverride 900;
+        mkDefault = lib.mkOverride 900;
       in
       {
         LoadModule = mkDefault c.modules;
@@ -265,22 +262,22 @@ in
           Ident = mkDefault c.nick;
           RealName = mkDefault c.nick;
           LoadModule = mkDefault c.userModules;
-          Network = mapAttrs (name: net: {
+          Network = lib.mapAttrs (name: net: {
             LoadModule = mkDefault net.modules;
-            Server = mkDefault "${net.server} ${optionalString net.useSSL "+"}${toString net.port} ${net.password}";
+            Server = mkDefault "${net.server} ${lib.optionalString net.useSSL "+"}${toString net.port} ${net.password}";
             Chan =
-              optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = mkDefault { }; }
-              // listToAttrs (map (n: nameValuePair "#${n}" (mkDefault { })) net.channels);
+              lib.optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = mkDefault { }; }
+              // lib.listToAttrs (map (n: lib.nameValuePair "#${n}" (mkDefault { })) net.channels);
             extraConfig = if net.extraConf == "" then mkDefault null else net.extraConf;
           }) c.networks;
           extraConfig = [ c.passBlock ];
         };
-        extraConfig = optional (c.extraZncConf != "") c.extraZncConf;
+        extraConfig = lib.optional (c.extraZncConf != "") c.extraZncConf;
       };
   };
 
   imports = [
-    (mkRemovedOptionModule [ "services" "znc" "zncConf" ] ''
+    (lib.mkRemovedOptionModule [ "services" "znc" "zncConf" ] ''
       Instead of `services.znc.zncConf = "... foo ...";`, use
       `services.znc.configFile = pkgs.writeText "znc.conf" "... foo ...";`.
     '')
