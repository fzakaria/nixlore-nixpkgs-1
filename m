From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] checkpoint
Date: Tue, 07 Jan 2025 03:19:54 +0000
Message-ID: <371665.patch.8279bc38687d@nixpkgs.nixlore.dev>
In-Reply-To: <371665@nixpkgs.nixlore.dev>
References: <371665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371665/commits/8279bc38687df9d0a08c2cca2196ea94ea3d3ff2
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 lib/tests/modules/merge-module-with-key.nix   |  14 +-
 .../services/networking/hylafax/options.nix   |  78 ++++------
 nixos/modules/services/networking/solanum.nix |   8 +-
 .../services/networking/strongswan.nix        |  28 +---
 .../modules/services/networking/sunshine.nix  |  18 +--
 .../services/networking/suricata/default.nix  |  29 +---
 .../services/networking/suricata/settings.nix |  15 +-
 .../services/networking/tailscale-auth.nix    |  11 +-
 .../networking/technitium-dns-server.nix      |   7 -
 .../services/networking/wasabibackend.nix     |  10 --
 .../services/networking/wg-access-server.nix  |   7 -
 .../networking/wireguard-networkd.nix         |  59 +++----
 .../modules/services/networking/yggdrasil.nix |  14 +-
 nixos/modules/services/networking/zenohd.nix  |   6 -
 nixos/modules/services/search/tika.nix        |  11 +-
 nixos/modules/services/search/typesense.nix   |  17 +-
 nixos/modules/services/security/aesmd.nix     |  29 +---
 nixos/modules/services/security/canaille.nix  |  26 +---
 nixos/modules/services/security/kanidm.nix    | 145 +++++++-----------
 nixos/modules/services/security/torsocks.nix  |   2 +-
 nixos/modules/services/system/dbus.nix        |   4 +-
 nixos/modules/services/system/earlyoom.nix    |  17 +-
 .../services/system/kerberos/default.nix      |   1 -
 nixos/modules/services/system/swapspace.nix   |   7 -
 nixos/modules/services/torrent/bitmagnet.nix  |  46 ++----
 .../modules/services/torrent/transmission.nix |  27 +---
 nixos/modules/services/tracing/tempo.nix      |   7 -
 nixos/modules/services/ttys/kmscon.nix        |  18 +--
 nixos/modules/services/video/frigate.nix      |  37 ++---
 .../modules/services/video/go2rtc/default.nix |  18 +--
 nixos/modules/services/video/ustreamer.nix    |  12 +-
 nixos/modules/services/video/v4l2-relayd.nix  |  30 +---
 nixos/modules/services/video/wivrn.nix        |  28 +---
 nixos/modules/services/web-apps/actual.nix    |  12 +-
 nixos/modules/services/web-apps/akkoma.nix    | 107 ++++---------
 nixos/modules/services/web-apps/bluemap.nix   |   2 -
 .../services/web-apps/c2fmzq-server.nix       |   7 -
 .../modules/services/web-apps/calibre-web.nix |   6 +-
 nixos/modules/services/web-apps/crabfit.nix   |  29 +---
 nixos/modules/services/web-apps/cryptpad.nix  |  18 +--
 nixos/modules/services/web-apps/dashy.nix     |  13 +-
 nixos/modules/services/web-apps/documize.nix  |   4 +-
 nixos/modules/services/web-apps/dolibarr.nix  |  31 +---
 .../modules/services/web-apps/engelsystem.nix |  10 --
 nixos/modules/services/web-apps/gancio.nix    |  23 +--
 nixos/modules/services/web-apps/glance.nix    |  11 +-
 nixos/modules/services/web-apps/hedgedoc.nix  |   2 -
 .../services/web-apps/immich-public-proxy.nix |   6 -
 nixos/modules/services/web-apps/immich.nix    |  20 +--
 nixos/modules/services/web-apps/isso.nix      |   8 -
 nixos/modules/services/web-apps/keycloak.nix  |  48 ++----
 nixos/modules/services/web-apps/komga.nix     |  15 +-
 .../modules/services/web-apps/limesurvey.nix  |  22 +--
 nixos/modules/services/web-apps/mediawiki.nix |  18 +--
 .../services/web-apps/meme-bingo-web.nix      |   9 --
 nixos/modules/services/web-apps/miniflux.nix  |   9 --
 nixos/modules/services/web-apps/moodle.nix    |  20 +--
 nixos/modules/services/web-apps/movim.nix     |  28 +---
 .../web-apps/nextcloud-whiteboard-server.nix  |   7 -
 .../services/web-apps/open-web-calendar.nix   |  10 --
 nixos/modules/services/web-apps/pict-rs.nix   |   5 +-
 .../services/web-apps/pingvin-share.nix       |   7 -
 .../services/web-apps/plantuml-server.nix     |  16 +-
 .../services/web-apps/porn-vault/default.nix  |  11 +-
 nixos/modules/services/web-apps/pretix.nix    |  52 ++-----
 nixos/modules/services/web-apps/rimgo.nix     |  18 +--
 nixos/modules/services/web-apps/screego.nix   |   3 +-
 .../services/web-apps/suwayomi-server.nix     |   9 +-
 nixos/modules/services/web-apps/wakapi.nix    |  20 +--
 .../modules/services/web-apps/writefreely.nix |   4 -
 .../services/web-apps/your_spotify.nix        |  49 ++----
 nixos/modules/services/web-apps/zabbix.nix    |  30 +---
 nixos/modules/services/web-apps/zitadel.nix   |   8 -
 .../web-servers/apache-httpd/default.nix      |  26 ++--
 .../apache-httpd/location-options.nix         |   4 +-
 .../apache-httpd/vhost-options.nix            |  18 +--
 .../web-servers/caddy/vhost-options.nix       |   4 +-
 .../web-servers/nginx/tailscale-auth.nix      |  19 +--
 .../services/x11/desktop-managers/budgie.nix  |  12 +-
 .../services/x11/desktop-managers/default.nix |   2 -
 .../services/x11/desktop-managers/gnome.nix   |  20 +--
 .../services/x11/desktop-managers/phosh.nix   |   2 +-
 .../services/x11/desktop-managers/plasma5.nix |  15 +-
 .../services/x11/display-managers/default.nix |   6 +-
 .../services/x11/window-managers/default.nix  |   1 -
 .../system/activation/activatable-system.nix  |   5 -
 .../system/activation/specialisation.nix      |  14 +-
 nixos/modules/system/boot/binfmt.nix          |  11 +-
 .../modules/system/boot/loader/grub/grub.nix  |  56 ++-----
 nixos/modules/system/boot/uvesafb.nix         |   6 -
 nixos/modules/system/build.nix                |   3 -
 nixos/modules/tasks/filesystems/btrfs.nix     |  29 +---
 nixos/modules/virtualisation/build-vm.nix     |   5 -
 nixos/modules/virtualisation/containers.nix   |   3 -
 .../virtualisation/google-compute-config.nix  |  14 +-
 .../modules/virtualisation/podman/default.nix |   2 -
 .../podman/network-socket-ghostunnel.nix      |   5 -
 .../virtualisation/podman/network-socket.nix  |   5 -
 nixos/modules/virtualisation/vmware-guest.nix |  20 +--
 nixos/modules/virtualisation/xen-dom0.nix     | 125 ++++++---------
 nixos/tests/alice-lg.nix                      |   1 -
 nixos/tests/bird.nix                          |   1 -
 nixos/tests/birdwatcher.nix                   |   1 -
 nixos/tests/calibre-server.nix                |  17 +-
 nixos/tests/prometheus-exporters.nix          |  19 ++-
 nixos/tests/replace-dependencies/guest.nix    |  50 +++---
 nixos/tests/sudo-rs.nix                       |   3 +-
 nixos/tests/wine.nix                          |  11 +-
 pkgs/top-level/release-cross.nix              |   2 +-
 109 files changed, 533 insertions(+), 1517 deletions(-)

diff --git a/lib/tests/modules/merge-module-with-key.nix b/lib/tests/modules/merge-module-with-key.nix
index 3f1663dd937e..91ac2203c534 100644
--- a/lib/tests/modules/merge-module-with-key.nix
+++ b/lib/tests/modules/merge-module-with-key.nix
@@ -1,7 +1,5 @@
 { lib, ... }:
 let
-  inherit (lib) mkOption types;
-
   moduleWithoutKey = {
     config = {
       raw = "pear";
@@ -17,16 +15,16 @@ let
 
   decl = {
     options = {
-      raw = mkOption {
-        type = types.lines;
+      raw = lib.mkOption {
+        type = lib.types.lines;
       };
     };
   };
 in
 {
   options = {
-    once = mkOption {
-      type = types.submodule {
+    once = lib.mkOption {
+      type = lib.types.submodule {
         imports = [
           decl
           moduleWithKey
@@ -35,8 +33,8 @@ in
       };
       default = { };
     };
-    twice = mkOption {
-      type = types.submodule {
+    twice = lib.mkOption {
+      type = lib.types.submodule {
         imports = [
           decl
           moduleWithoutKey
diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
index 901896cdd7a2..7332b2c45aa1 100644
--- a/nixos/modules/services/networking/hylafax/options.nix
+++ b/nixos/modules/services/networking/hylafax/options.nix
@@ -6,22 +6,6 @@
 }:
 
 let
-
-  inherit (lib.options) literalExpression mkEnableOption lib.mkOption;
-  inherit (lib.types)
-    bool
-    enum
-    ints
-    lines
-    attrsOf
-    nonEmptyStr
-    nullOr
-    path
-    str
-    submodule
-    ;
-  inherit (lib.modules) mkDefault mkIf mkMerge;
-
   commonDescr = ''
     Values can be either strings or integers
     (which will be added to the config file verbatimly)
@@ -40,15 +24,9 @@ let
     # This type definition resolves all
     # those types into a list of strings.
     let
-      inherit (lib.types)
-        attrsOf
-        coercedTo
-        int
-        listOf
-        ;
-      innerType = coercedTo bool (x: if x then "Yes" else "No") (coercedTo int (toString) str);
+      innerType = lib.types.coercedTo lib.types.bool (x: if x then "Yes" else "No") (lib.types.coercedTo lib.types.int (toString) lib.types.str);
     in
-    attrsOf (coercedTo innerType lib.singleton (listOf innerType));
+    lib.types.attrsOf (lib.types.coercedTo innerType lib.singleton (lib.types.listOf innerType));
 
   cfg = config.services.hylafax;
 
@@ -57,7 +35,7 @@ let
     {
       options = {
         name = lib.mkOption {
-          type = nonEmptyStr;
+          type = lib.types.nonEmptyStr;
           example = "ttyS1";
           description = ''
             Name of modem device,
@@ -65,7 +43,7 @@ let
           '';
         };
         type = lib.mkOption {
-          type = nonEmptyStr;
+          type = lib.types.nonEmptyStr;
           example = "cirrus";
           description = ''
             Name of modem configuration file,
@@ -97,7 +75,7 @@ let
     let
       inherit (config.security) wrapperDir;
       inherit (config.services.mail.sendmailSetuidWrapper) program;
-      mkIfDefault = cond: value: mkIf cond (mkDefault value);
+      mkIfDefault = cond: value: lib.mkIf cond (lib.mkDefault value);
       noWrapper = config.services.mail.sendmailSetuidWrapper == null;
       # If a sendmail setuid wrapper exists,
       # we add the path to the default configuration file.
@@ -108,7 +86,7 @@ let
         (lib.mkIfDefault (!noWrapper) "${wrapperDir}/${program}")
       ];
       importDefaultConfig =
-        file: lib.attrsets.mapAttrs (lib.trivial.const mkDefault) (import file { inherit pkgs; });
+        file: lib.attrsets.mapAttrs (lib.trivial.const lib.mkDefault) (import file { inherit pkgs; });
       c.commonModemConfig = importDefaultConfig ./modem-default.nix;
       c.faxqConfig = importDefaultConfig ./faxq-default.nix;
       c.hfaxdConfig = importDefaultConfig ./hfaxd-default.nix;
@@ -118,7 +96,7 @@ let
   localConfig =
     let
       c.hfaxdConfig.UserAccessFile = cfg.userAccessFile;
-      c.faxqConfig = lib.attrsets.mapAttrs (lib.trivial.const (v: mkIf (v != null) v)) {
+      c.faxqConfig = lib.attrsets.mapAttrs (lib.trivial.const (v: lib.mkIf (v != null) v)) {
         AreaCode = cfg.areaCode;
         CountryCode = cfg.countryCode;
         LongDistancePrefix = cfg.longDistancePrefix;
@@ -137,7 +115,7 @@ in
     enable = lib.mkEnableOption "HylaFAX server";
 
     autostart = lib.mkOption {
-      type = bool;
+      type = lib.bool;
       default = true;
       example = false;
       description = ''
@@ -149,35 +127,35 @@ in
     };
 
     countryCode = lib.mkOption {
-      type = nullOr nonEmptyStr;
+      type = lib.types.nullOr lib.types.nonEmptyStr;
       default = null;
       example = "49";
       description = "Country code for server and all modems.";
     };
 
     areaCode = lib.mkOption {
-      type = nullOr nonEmptyStr;
+      type = lib.types.nullOr lib.types.nonEmptyStr;
       default = null;
       example = "30";
       description = "Area code for server and all modems.";
     };
 
     longDistancePrefix = lib.mkOption {
-      type = nullOr str;
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "0";
       description = "Long distance prefix for server and all modems.";
     };
 
     internationalPrefix = lib.mkOption {
-      type = nullOr str;
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "00";
       description = "International prefix for server and all modems.";
     };
 
     spoolAreaPath = lib.mkOption {
-      type = path;
+      type = lib.types.path;
       default = "/var/spool/fax";
       description = ''
         The spooling area will be created/maintained
@@ -186,7 +164,7 @@ in
     };
 
     userAccessFile = lib.mkOption {
-      type = path;
+      type = lib.types.path;
       default = "/etc/hosts.hfaxd";
       description = ''
         The {file}`hosts.hfaxd`
@@ -210,7 +188,7 @@ in
     };
 
     sendmailPath = lib.mkOption {
-      type = path;
+      type = lib.types.path;
       example = lib.literalExpression ''"''${pkgs.postfix}/bin/sendmail"'';
       # '' ;  # fix vim
       description = ''
@@ -261,7 +239,7 @@ in
     };
 
     modems = lib.mkOption {
-      type = attrsOf (submodule [ modemConfigOptions ]);
+      type = lib.types.attrsOf (lib.types.submodule [ modemConfigOptions ]);
       default = { };
       example.ttyS1 = {
         type = "cirrus";
@@ -278,7 +256,7 @@ in
     };
 
     spoolExtraInit = lib.mkOption {
-      type = lines;
+      type = lib.types.lines;
       default = "";
       example = "chmod 0755 .  # everyone may read my faxes";
       description = ''
@@ -287,13 +265,13 @@ in
       '';
     };
 
-    faxcron.enable.spoolInit = mkEnableOption ''
+    faxcron.enable.spoolInit = lib.mkEnableOption ''
       purging old files from the spooling area with
       {file}`faxcron`
       each time the spooling area is initialized
     '';
     faxcron.enable.frequency = lib.mkOption {
-      type = nullOr nonEmptyStr;
+      type = lib.types.nullOr lib.types.nonEmptyStr;
       default = null;
       example = "daily";
       description = ''
@@ -303,7 +281,7 @@ in
       '';
     };
     faxcron.infoDays = lib.mkOption {
-      type = ints.positive;
+      type = lib.types.ints.positive;
       default = 30;
       description = ''
         Set the expiration time for data in the
@@ -311,7 +289,7 @@ in
       '';
     };
     faxcron.logDays = lib.mkOption {
-      type = ints.positive;
+      type = lib.types.ints.positive;
       default = 30;
       description = ''
         Set the expiration time for
@@ -319,7 +297,7 @@ in
       '';
     };
     faxcron.rcvDays = lib.mkOption {
-      type = ints.positive;
+      type = lib.types.ints.positive;
       default = 7;
       description = ''
         Set the expiration time for files in
@@ -327,13 +305,13 @@ in
       '';
     };
 
-    faxqclean.enable.spoolInit = mkEnableOption ''
+    faxqclean.enable.spoolInit = lib.mkEnableOption ''
       purging old files from the spooling area with
       {file}`faxqclean`
       each time the spooling area is initialized
     '';
     faxqclean.enable.frequency = lib.mkOption {
-      type = nullOr nonEmptyStr;
+      type = lib.types.nullOr lib.types.nonEmptyStr;
       default = null;
       example = "daily";
       description = ''
@@ -343,7 +321,7 @@ in
       '';
     };
     faxqclean.archiving = lib.mkOption {
-      type = enum [
+      type = lib.types.enum [
         "never"
         "as-flagged"
         "always"
@@ -360,7 +338,7 @@ in
       '';
     };
     faxqclean.doneqMinutes = lib.mkOption {
-      type = ints.positive;
+      type = lib.types.ints.positive;
       default = 15;
       example = lib.literalExpression "24*60";
       description = ''
@@ -370,7 +348,7 @@ in
       '';
     };
     faxqclean.docqMinutes = lib.mkOption {
-      type = ints.positive;
+      type = lib.types.ints.positive;
       default = 60;
       example = lib.literalExpression "24*60";
       description = ''
@@ -382,7 +360,7 @@ in
 
   };
 
-  config.services.hylafax = lib.mkIf (config.services.hylafax.enable) (mkMerge [
+  config.services.hylafax = lib.mkIf (config.services.hylafax.enable) (lib.mkMerge [
     defaultConfig
     localConfig
   ]);
diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
index 7fd9b27d3f8f..97876a2269a4 100644
--- a/nixos/modules/services/networking/solanum.nix
+++ b/nixos/modules/services/networking/solanum.nix
@@ -6,12 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    types
-    ;
   inherit (pkgs) solanum util-linux;
   cfg = config.services.solanum;
 
@@ -69,7 +63,7 @@ in
       };
 
       motd = lib.mkOption {
-        type = lib.types.nullOr types.lines;
+        type = lib.types.nullOr lib.types.lines;
         default = null;
         description = ''
           Solanum MOTD text.
diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 4ab37fd6d863..0b9bf158f8a9 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -8,21 +8,10 @@
 let
 
   inherit (builtins) toFile;
-  inherit (lib)
-    concatMapStrings
-    concatStringsSep
-    mapAttrsToList
-    mkIf
-    mkEnableOption
-    lib.mkOption
-    types
-    literalExpression
-    lib.optionalString
-    ;
 
   cfg = config.services.strongswan;
 
-  ipsecSecrets = secrets: concatMapStrings (f: "include ${f}\n") secrets;
+  ipsecSecrets = secrets: lib.concatMapStrings (f: "include ${f}\n") secrets;
 
   ipsecConf =
     {
@@ -34,10 +23,10 @@ let
       # https://wiki.strongswan.org/projects/strongswan/wiki/IpsecConf
       makeSections =
         type: sections:
-        concatStringsSep "\n\n" (
-          mapAttrsToList (
+        lib.concatStringsSep "\n\n" (
+          lib.mapAttrsToList (
             sec: attrs:
-            "${type} ${sec}\n" + (lib.concatStringsSep "\n" (mapAttrsToList (k: v: "  ${k}=${v}") attrs))
+            "${type} ${sec}\n" + (lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "  ${k}=${v}") attrs))
           ) sections
         );
       setupConf = makeSections "config" { inherit setup; };
@@ -108,7 +97,7 @@ in
     };
 
     connections = lib.mkOption {
-      type = lib.types.attrsOf (types.attrsOf types.str);
+      type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
       default = { };
       example = lib.literalExpression ''
         {
@@ -132,7 +121,7 @@ in
     };
 
     ca = lib.mkOption {
-      type = lib.types.attrsOf (types.attrsOf types.str);
+      type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
       default = { };
       example = {
         strongswan = {
@@ -169,8 +158,7 @@ in
   };
 
   config =
-    with cfg;
-    mkIf enable {
+    lib.mkIf cfg.enable {
 
       # here we should use the default strongswan ipsec.secrets and
       # append to it (default one is empty so not a pb for now)
@@ -189,7 +177,7 @@ in
         after = [ "network-online.target" ];
         environment = {
           STRONGSWAN_CONF = strongswanConf {
-            inherit
+            inherit (cfg)
               setup
               connections
               ca
diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 33122a1d80a8..2c79fbc718de 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -6,18 +6,6 @@
   ...
 }:
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    literalExpression
-    mkIf
-    mkDefault
-    types
-    lib.optionals
-    getExe
-    ;
-  inherit (utils) escapeSystemdExecArgs;
   cfg = config.services.sunshine;
 
   # ports used are offset from a single base port, see https://docs.lizardbyte.dev/projects/sunshine/en/latest/about/advanced_usage.html#port
@@ -163,7 +151,7 @@ in
       owner = "root";
       group = "root";
       capabilities = "cap_sys_admin+p";
-      source = getExe cfg.package;
+      source = lib.getExe cfg.package;
     };
 
     systemd.user.services.sunshine = {
@@ -181,9 +169,9 @@ in
 
       serviceConfig = {
         # only add configFile if an application or a setting other than the default port is set to allow configuration from web UI
-        ExecStart = escapeSystemdExecArgs (
+        ExecStart = utils.escapeSystemdExecArgs (
           [
-            (if cfg.capSysAdmin then "${config.security.wrapperDir}/sunshine" else "${getExe cfg.package}")
+            (if cfg.capSysAdmin then "${config.security.wrapperDir}/sunshine" else "${lib.getExe cfg.package}")
           ]
           ++ lib.optionals (
             cfg.applications.apps != [ ]
diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 6eb915cdeef3..c1b46929ff5e 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -8,18 +8,6 @@ let
   cfg = config.services.suricata;
   pkg = cfg.package;
   yaml = pkgs.formats.yaml { };
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    types
-    literalExpression
-    filterAttrsRecursive
-    concatStringsSep
-    strings
-    lists
-    mkIf
-    ;
 in
 {
   meta.maintainers = with lib.maintainers; [ felbinger ];
@@ -39,7 +27,7 @@ in
           ---
           ${builtins.readFile (
             yaml.generate "suricata-settings-raw.yaml" (
-              filterAttrsRecursive (name: value: value != null) cfg.settings
+              lib.filterAttrsRecursive (name: value: value != null) cfg.settings
             )
           )}
         '';
@@ -153,17 +141,14 @@ in
   config =
     let
       captureInterfaces =
-        let
-          inherit (lists) unique lib.optionals;
-        in
-        unique (
+        lib.unique (
           map (e: e.interface) (
-            (optionals (cfg.settings.af-packet != null) cfg.settings.af-packet)
-            ++ (optionals (cfg.settings.af-xdp != null) cfg.settings.af-xdp)
-            ++ (optionals (
+            (lib.optionals (cfg.settings.af-packet != null) cfg.settings.af-packet)
+            ++ (lib.optionals (cfg.settings.af-xdp != null) cfg.settings.af-xdp)
+            ++ (lib.optionals (
               cfg.settings.dpdk != null && cfg.settings.dpdk.interfaces != null
             ) cfg.settings.dpdk.interfaces)
-            ++ (optionals (cfg.settings.pcap != null) cfg.settings.pcap)
+            ++ (lib.optionals (cfg.settings.pcap != null) cfg.settings.pcap)
           )
         );
     in
@@ -241,7 +226,7 @@ in
           after = [ "suricata-update.service" ];
           serviceConfig =
             let
-              interfaceOptions = strings.concatMapStrings (interface: " -i ${interface}") captureInterfaces;
+              interfaceOptions = lib.strings.concatMapStrings (interface: " -i ${interface}") captureInterfaces;
             in
             {
               ExecStartPre = "!${pkg}/bin/suricata -c ${cfg.configFile} -T";
diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
index 701a9028076b..d2584184c2ca 100644
--- a/nixos/modules/services/networking/suricata/settings.nix
+++ b/nixos/modules/services/networking/suricata/settings.nix
@@ -6,15 +6,9 @@
 }:
 let
   cfg = config.services.suricata;
-  inherit (lib)
-    mkEnableOption
-    lib.mkOption
-    types
-    literalExpression
-    ;
   mkDisableOption =
     name:
-    mkEnableOption name
+    lib.mkEnableOption name
     // {
       default = true;
       example = false;
@@ -25,11 +19,11 @@ in
   options = {
     vars = lib.mkOption {
       type = lib.types.nullOr (
-        types.submodule {
+        lib.types.submodule {
           options = {
             address-groups = lib.mkOption {
               type = (
-                types.submodule {
+                lib.types.submodule {
                   options = {
                     HOME_NET = lib.mkOption {
                       default = "[192.168.0.0/16,10.0.0.0/8,172.16.0.0/12]";
@@ -179,8 +173,7 @@ in
 
     stats = lib.mkOption {
       type =
-        with lib.types;
-        nullOr (submodule {
+        lib.types.nullOr (lib.types.submodule {
           options = {
             enable = lib.mkEnableOption "suricata global stats";
 
diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
index d9ce7865a38c..d4333518fc3b 100644
--- a/nixos/modules/services/networking/tailscale-auth.nix
+++ b/nixos/modules/services/networking/tailscale-auth.nix
@@ -6,15 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    getExe
-    maintainers
-    mkEnableOption
-    mkPackageOption
-    mkIf
-    lib.mkOption
-    types
-    ;
   cfg = config.services.tailscaleAuth;
 in
 {
@@ -70,7 +61,7 @@ in
       requires = [ "tailscale-nginx-auth.socket" ];
 
       serviceConfig = {
-        ExecStart = getExe cfg.package;
+        ExecStart = lib.getExe cfg.package;
         RuntimeDirectory = "tailscale-nginx-auth";
         User = cfg.user;
         Group = cfg.group;
diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
index e20ebc05f900..3bcf285d76f6 100644
--- a/nixos/modules/services/networking/technitium-dns-server.nix
+++ b/nixos/modules/services/networking/technitium-dns-server.nix
@@ -8,13 +8,6 @@
 let
   cfg = config.services.technitium-dns-server;
   stateDir = "/var/lib/technitium-dns-server";
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    mkIf
-    types
-    ;
 in
 {
   options.services.technitium-dns-server = {
diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
index 5e0499858d99..84f54c67d8fb 100644
--- a/nixos/modules/services/networking/wasabibackend.nix
+++ b/nixos/modules/services/networking/wasabibackend.nix
@@ -10,16 +10,6 @@ let
   cfg = config.services.wasabibackend;
   opt = options.services.wasabibackend;
 
-  inherit (lib)
-    literalExpression
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    lib.optionalAttrs
-    lib.optionalString
-    types
-    ;
-
   confOptions =
     {
       BitcoinRpcConnectionString = "${cfg.rpc.user}:${cfg.rpc.password}";
diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
index 4f0a7ab2d946..cd75d276ffaa 100644
--- a/nixos/modules/services/networking/wg-access-server.nix
+++ b/nixos/modules/services/networking/wg-access-server.nix
@@ -5,13 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    types
-    ;
-
   cfg = config.services.wg-access-server;
 
   settingsFormat = pkgs.formats.yaml { };
diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 1babfcadd311..bf0bd72099f2 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -6,28 +6,9 @@
 }:
 
 let
-  inherit (lib) types;
-  inherit (lib.attrsets)
-    filterAttrs
-    mapAttrs
-    mapAttrs'
-    mapAttrsToList
-    nameValuePair
-    ;
-  inherit (lib.lists)
-    concatMap
-    concatLists
-    filter
-    flatten
-    ;
-  inherit (lib.modules) mkIf;
-  inherit (lib.options) literalExpression lib.mkOption;
-  inherit (lib.strings) hasInfix replaceStrings;
-  inherit (lib.trivial) flip pipe;
-
-  removeNulls = filterAttrs (_: v: v != null);
-
-  escapeCredentialName = input: replaceStrings [ "\\" ] [ "_" ] input;
+  removeNulls = lib.filterAttrs (_: v: v != null);
+
+  escapeCredentialName = input: lib.replaceStrings [ "\\" ] [ "_" ] input;
 
   privateKeyCredential = interfaceName: escapeCredentialName "wireguard-${interfaceName}-private-key";
   presharedKeyCredential =
@@ -36,14 +17,14 @@ let
   interfaceCredentials =
     interfaceName: interface:
     [ "${privateKeyCredential interfaceName}:${interface.privateKeyFile}" ]
-    ++ pipe interface.peers [
-      (filter (peer: peer.presharedKeyFile != null))
+    ++ lib.pipe interface.peers [
+      (lib.filter (peer: peer.presharedKeyFile != null))
       (map (peer: "${presharedKeyCredential interfaceName peer}:${peer.presharedKeyFile}"))
     ];
 
   generateNetdev =
     name: interface:
-    nameValuePair "40-${name}" {
+    lib.nameValuePair "40-${name}" {
       netdevConfig = removeNulls {
         Kind = "wireguard";
         Name = name;
@@ -77,13 +58,13 @@ let
 
   cfg = config.networking.wireguard;
 
-  refreshEnabledInterfaces = filterAttrs (
+  refreshEnabledInterfaces = lib.filterAttrs (
     name: interface: interface.dynamicEndpointRefreshSeconds != 0
   ) cfg.interfaces;
 
   generateRefreshTimer =
     name: interface:
-    nameValuePair "wireguard-dynamic-refresh-${name}" {
+    lib.nameValuePair "wireguard-dynamic-refresh-${name}" {
       partOf = [ "wireguard-dynamic-refresh-${name}.service" ];
       wantedBy = [ "timers.target" ];
       description = "Wireguard dynamic endpoint refresh (${name}) timer";
@@ -93,7 +74,7 @@ let
 
   generateRefreshService =
     name: interface:
-    nameValuePair "wireguard-dynamic-refresh-${name}" {
+    lib.nameValuePair "wireguard-dynamic-refresh-${name}" {
       description = "Wireguard dynamic endpoint refresh (${name})";
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
@@ -152,8 +133,8 @@ in
     # https://github.com/systemd/systemd/issues/11103
     # https://github.com/systemd/systemd/pull/14915
 
-    assertions = concatLists (
-      flip mapAttrsToList cfg.interfaces (
+    assertions = lib.concatLists (
+      lib.flip lib.mapAttrsToList cfg.interfaces (
         name: interface:
         [
           # Interface assertions
@@ -190,14 +171,14 @@ in
             message = "networking.wireguard.interfaces.${name}.interfaceNamespace cannot be used with networkd.";
           }
         ]
-        ++ flip concatMap interface.ips (ip: [
+        ++ lib.flip lib.concatMap interface.ips (ip: [
           # IP assertions
           {
-            assertion = hasInfix "/" ip;
+            assertion = lib.hasInfix "/" ip;
             message = "networking.wireguard.interfaces.${name}.ips value \"${ip}\" requires a subnet (e.g. 192.0.2.1/32) with networkd.";
           }
         ])
-        ++ flip concatMap interface.peers (peer: [
+        ++ lib.flip lib.concatMap interface.peers (peer: [
           # Peer assertions
           {
             assertion = peer.presharedKey == null;
@@ -217,14 +198,14 @@ in
 
     systemd.network = {
       enable = true;
-      netdevs = mapAttrs' generateNetdev cfg.interfaces;
-      networks = mapAttrs generateNetwork cfg.interfaces;
+      netdevs = lib.mapAttrs' generateNetdev cfg.interfaces;
+      networks = lib.mapAttrs generateNetwork cfg.interfaces;
     };
 
-    systemd.timers = mapAttrs' generateRefreshTimer refreshEnabledInterfaces;
-    systemd.services = (mapAttrs' generateRefreshService refreshEnabledInterfaces) // {
-      systemd-networkd.serviceConfig.LoadCredential = flatten (
-        mapAttrsToList interfaceCredentials cfg.interfaces
+    systemd.timers = lib.mapAttrs' generateRefreshTimer refreshEnabledInterfaces;
+    systemd.services = (lib.mapAttrs' generateRefreshService refreshEnabledInterfaces) // {
+      systemd-networkd.serviceConfig.LoadCredential = lib.flatten (
+        lib.mapAttrsToList interfaceCredentials cfg.interfaces
       );
     };
   };
diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index da28c2008e30..f7b533b7f83f 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -1,8 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) mkIf lib.mkOption;
-  inherit (lib.types) nullOr path bool listOf str;
   keysPath = "/var/lib/yggdrasil/keys.json";
 
   cfg = config.services.yggdrasil;
@@ -60,7 +58,7 @@ in
       };
 
       configFile = lib.mkOption {
-        type = nullOr path;
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/run/keys/yggdrasil.conf";
         description = ''
@@ -75,14 +73,14 @@ in
       };
 
       group = lib.mkOption {
-        type = nullOr str;
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "wheel";
         description = "Group to grant access to the Yggdrasil control socket. If `null`, only root can access the socket.";
       };
 
       openMulticastPort = lib.mkOption {
-        type = bool;
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the UDP port used for multicast peer discovery. The
@@ -97,7 +95,7 @@ in
       };
 
       denyDhcpcdInterfaces = lib.mkOption {
-        type = listOf str;
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "tap*" ];
         description = ''
@@ -119,7 +117,7 @@ in
       '';
 
       extraArgs = lib.mkOption {
-        type = listOf str;
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "-loglevel" "info" ];
         description = "Extra command line arguments.";
@@ -206,7 +204,7 @@ in
           RuntimeDirectoryMode = "0750";
           BindReadOnlyPaths = lib.optional cfg.persistentKeys keysPath;
           LoadCredential =
-            mkIf configFileProvided "yggdrasil.conf:${cfg.configFile}";
+            lib.mkIf configFileProvided "yggdrasil.conf:${cfg.configFile}";
 
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
diff --git a/nixos/modules/services/networking/zenohd.nix b/nixos/modules/services/networking/zenohd.nix
index f2b66ae1b83b..4963e708afe0 100644
--- a/nixos/modules/services/networking/zenohd.nix
+++ b/nixos/modules/services/networking/zenohd.nix
@@ -6,12 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    types
-    mkDefault
-    lib.mkOption
-    ;
-
   json = pkgs.formats.json { };
 
   cfg = config.services.zenohd;
diff --git a/nixos/modules/services/search/tika.nix b/nixos/modules/services/search/tika.nix
index 448f2143b0bd..2c30fe7e09f8 100644
--- a/nixos/modules/services/search/tika.nix
+++ b/nixos/modules/services/search/tika.nix
@@ -7,15 +7,6 @@
 
 let
   cfg = config.services.tika;
-  inherit (lib)
-    literalExpression
-    mkIf
-    mkEnableOption
-    lib.mkOption
-    mkPackageOption
-    getExe
-    types
-    ;
 in
 {
   meta.maintainers = [ lib.maintainers.drupol ];
@@ -84,7 +75,7 @@ in
         {
           Type = "simple";
 
-          ExecStart = "${getExe package} --host ${cfg.listenAddress} --port ${toString cfg.port} ${
+          ExecStart = "${lib.getExe package} --host ${cfg.listenAddress} --port ${toString cfg.port} ${
             lib.optionalString (cfg.configFile != null) "--config ${cfg.configFile}"
           }";
           DynamicUser = true;
diff --git a/nixos/modules/services/search/typesense.nix b/nixos/modules/services/search/typesense.nix
index 027705787fdb..ce15955218ce 100644
--- a/nixos/modules/services/search/typesense.nix
+++ b/nixos/modules/services/search/typesense.nix
@@ -5,22 +5,11 @@
   ...
 }:
 let
-  inherit (lib)
-    concatMapStringsSep
-    generators
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    lib.optionalString
-    types
-    ;
-
   cfg = config.services.typesense;
   settingsFormatIni = pkgs.formats.ini {
-    listToValue = concatMapStringsSep " " (generators.mkValueStringDefault { });
-    mkKeyValue = generators.mkKeyValueDefault {
-      mkValueString = v: if v == null then "" else generators.mkValueStringDefault { } v;
+    listToValue = lib.concatMapStringsSep " " (lib.generators.mkValueStringDefault { });
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString = v: if v == null then "" else lib.generators.mkValueStringDefault { } v;
     } "=";
   };
   configFile = settingsFormatIni.generate "typesense.ini" cfg.settings;
diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index ebad2bc52a26..4b16e30b40cf 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -6,33 +6,18 @@
   ...
 }:
 let
-  inherit (lib)
-    concatStringsSep
-    literalExpression
-    makeLibraryPath
-    mkEnableOption
-    mkForce
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    mkRemovedOptionModule
-    lib.optional
-    types
-    ;
-
   cfg = config.services.aesmd;
   opt = options.services.aesmd;
 
   sgx-psw = cfg.package;
 
   configFile =
-    with cfg.settings;
     pkgs.writeText "aesmd.conf" (
-      concatStringsSep "\n" (
-        lib.optional (whitelistUrl != null) "whitelist url = ${whitelistUrl}"
-        ++ lib.optional (proxy != null) "aesm proxy = ${proxy}"
-        ++ lib.optional (proxyType != null) "proxy type = ${proxyType}"
-        ++ lib.optional (defaultQuotingType != null) "default quoting type = ${defaultQuotingType}"
+      lib.concatStringsSep "\n" (
+        lib.optional (cfg.settings.whitelistUrl != null) "whitelist url = ${cfg.settings.whitelistUrl}"
+        ++ lib.optional (cfg.settings.proxy != null) "aesm proxy = ${cfg.settings.proxy}"
+        ++ lib.optional (cfg.settings.proxyType != null) "proxy type = ${cfg.settings.proxyType}"
+        ++ lib.optional (cfg.settings.defaultQuotingType != null) "default quoting type = ${cfg.settings.defaultQuotingType}"
         ++
           # Newline at end of file
           [ "" ]
@@ -132,7 +117,7 @@ in
     # Make sure the AESM service can find the SGX devices until
     # https://github.com/intel/linux-sgx/issues/772 is resolved
     # and updated in nixpkgs.
-    hardware.cpu.intel.sgx.enableDcapCompat = mkForce true;
+    hardware.cpu.intel.sgx.enableDcapCompat = lib.mkForce true;
 
     systemd.services.aesmd =
       let
@@ -152,7 +137,7 @@ in
         environment = {
           NAME = "aesm_service";
           AESM_PATH = storeAesmFolder;
-          LD_LIBRARY_PATH = makeLibraryPath [ cfg.quoteProviderLibrary ];
+          LD_LIBRARY_PATH = lib.makeLibraryPath [ cfg.quoteProviderLibrary ];
         } // cfg.environment;
 
         # Make sure any of the SGX application enclave devices is available
diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index d20eefd7a023..74224a85527c 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -8,25 +8,13 @@
 let
   cfg = config.services.canaille;
 
-  inherit (lib)
-    lib.mkOption
-    mkIf
-    mkEnableOption
-    mkPackageOption
-    types
-    getExe
-    lib.optional
-    converge
-    filterAttrsRecursive
-    ;
-
   dataDir = "/var/lib/canaille";
   secretsDir = "${dataDir}/secrets";
 
   settingsFormat = pkgs.formats.toml { };
 
   # Remove null values, so we can document lib.optional/forbidden values that don't end up in the generated TOML file.
-  filterConfig = converge (lib.filterAttrsRecursive (_: v: v != null));
+  filterConfig = lib.converge (lib.filterAttrsRecursive (_: v: v != null));
 
   finalPackage = cfg.package.overridePythonAttrs (old: {
     dependencies =
@@ -144,7 +132,7 @@ in
                 See also [the documentation](https://canaille.readthedocs.io/en/latest/references/configuration.html#canaille.core.configuration.ACLSettings).
               '';
               type = lib.types.nullOr (
-                types.submodule {
+                lib.types.submodule {
                   freeformType = settingsFormat.type;
                   options = { };
                 }
@@ -162,7 +150,7 @@ in
                 See also [the documentation](https://canaille.readthedocs.io/en/latest/references/configuration.html#canaille.core.configuration.SMTPSettings).
               '';
               type = lib.types.nullOr (
-                types.submodule {
+                lib.types.submodule {
                   freeformType = settingsFormat.type;
                   options = {
                     PASSWORD = lib.mkOption {
@@ -186,7 +174,7 @@ in
               OpenID Connect settings. See [the documentation](https://canaille.readthedocs.io/en/latest/references/configuration.html#canaille.oidc.configuration.OIDCSettings).
             '';
             type = lib.types.nullOr (
-              types.submodule {
+              lib.types.submodule {
                 freeformType = settingsFormat.type;
                 options = {
                   JWT.PRIVATE_KEY = lib.mkOption {
@@ -209,7 +197,7 @@ in
               yet supported by the module, so use at your own risk!
             '';
             type = lib.types.nullOr (
-              types.submodule {
+              lib.types.submodule {
                 freeformType = settingsFormat.type;
                 options = {
                   BIND_PW = lib.mkOption {
@@ -283,7 +271,7 @@ in
       after = lib.optional createLocalPostgresqlDb "postgresql.service";
       serviceConfig = commonServiceConfig // {
         Type = "oneshot";
-        ExecStart = "${getExe finalPackage} install";
+        ExecStart = "${lib.getExe finalPackage} install";
       };
     };
 
@@ -313,7 +301,7 @@ in
             });
           in
           ''
-            ${getExe gunicorn} \
+            ${lib.getExe gunicorn} \
               --name=canaille \
               --bind='unix:///run/canaille.socket' \
               'canaille:create_app()'
diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 9fbe48dce6ea..0577b0c385e6 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -6,54 +6,21 @@
   ...
 }:
 let
-  inherit (lib)
-    any
-    attrNames
-    attrValues
-    concatLines
-    concatLists
-    converge
-    filter
-    filterAttrs
-    filterAttrsRecursive
-    flip
-    foldl'
-    getExe
-    hasInfix
-    hasPrefix
-    isStorePath
-    last
-    mapAttrsToList
-    mkEnableOption
-    mkForce
-    mkIf
-    mkMerge
-    lib.mkOption
-    mkPackageOption
-    lib.optional
-    lib.optionals
-    lib.optionalString
-    splitString
-    subtractLists
-    types
-    unique
-    ;
-
   cfg = config.services.kanidm;
   settingsFormat = pkgs.formats.toml { };
   # Remove null values, so we can document lib.optional values that don't end up in the generated TOML file.
-  filterConfig = converge (lib.filterAttrsRecursive (_: v: v != null));
+  filterConfig = lib.converge (lib.filterAttrsRecursive (_: v: v != null));
   serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.serverSettings);
   clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.clientSettings);
   unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unixSettings);
-  provisionSecretFiles = filter (x: x != null) (
+  provisionSecretFiles = lib.filter (x: x != null) (
     [
       cfg.provision.idmAdminPasswordFile
       cfg.provision.adminPasswordFile
     ]
-    ++ mapAttrsToList (_: x: x.basicSecretFile) cfg.provision.systems.oauth2
+    ++ lib.mapAttrsToList (_: x: x.basicSecretFile) cfg.provision.systems.oauth2
   );
-  secretDirectories = unique (
+  secretDirectories = lib.unique (
     map builtins.dirOf (
       [
         cfg.serverSettings.tls_chain
@@ -67,12 +34,12 @@ let
   # This makes sure that if e.g. the tls_chain is in the nix store and /nix/store is already in the mount
   # paths, no new bind mount is added. Adding subpaths caused problems on ofborg.
   hasPrefixInList =
-    list: newPath: any (path: hasPrefix (builtins.toString path) (builtins.toString newPath)) list;
-  mergePaths = foldl' (
+    list: newPath: lib.any (path: lib.hasPrefix (builtins.toString path) (builtins.toString newPath)) list;
+  mergePaths = lib.foldl' (
     merged: newPath:
     let
       # If the new path is a prefix to some existing path, we need to filter it out
-      filteredPaths = filter (p: !hasPrefix (builtins.toString newPath) (builtins.toString p)) merged;
+      filteredPaths = lib.filter (p: !lib.hasPrefix (builtins.toString newPath) (builtins.toString p)) merged;
       # If a prefix of the new path is already in the list, do not add it
       filteredNew = lib.optional (!hasPrefixInList filteredPaths newPath) newPath;
     in
@@ -137,7 +104,7 @@ let
       default = true;
     };
 
-  filterPresent = filterAttrs (_: v: v.present);
+  filterPresent = lib.filterAttrs (_: v: v.present);
 
   provisionStateJson = pkgs.writeText "provision-state.json" (
     builtins.toJSON { inherit (cfg.provision) groups persons systems; }
@@ -175,7 +142,7 @@ let
           echo "kanidm provision: Failed to recover admin account" >&2
           exit 1
         fi
-        if ! KANIDM_IDM_ADMIN_PASSWORD=$(grep '{"password' <<< "$recover_out" | ${getExe pkgs.jq} -r .password); then
+        if ! KANIDM_IDM_ADMIN_PASSWORD=$(grep '{"password' <<< "$recover_out" | ${lib.getExe pkgs.jq} -r .password); then
           echo "$recover_out" >&2
           echo "kanidm provision: Failed to parse password for idm_admin account" >&2
           exit 1
@@ -187,7 +154,7 @@ let
 
     # Wait for the kanidm server to come online
     count=0
-    while ! ${getExe pkgs.curl} -L --silent --max-time 1 --connect-timeout 1 --fail \
+    while ! ${lib.getExe pkgs.curl} -L --silent --max-time 1 --connect-timeout 1 --fail \
        ${lib.optionalString cfg.provision.acceptInvalidCerts "--insecure"} \
        ${cfg.provision.instanceUrl} >/dev/null
     do
@@ -203,7 +170,7 @@ let
     ${maybeRecoverAdmin}
 
     KANIDM_PROVISION_IDM_ADMIN_TOKEN=$KANIDM_IDM_ADMIN_PASSWORD \
-      ${getExe pkgs.kanidm-provision} \
+      ${lib.getExe pkgs.kanidm-provision} \
         ${lib.optionalString (!cfg.provision.autoRemove) "--no-auto-remove"} \
         ${lib.optionalString cfg.provision.acceptInvalidCerts "--accept-invalid-certs"} \
         --url "${cfg.provision.instanceUrl}" \
@@ -215,21 +182,21 @@ let
       address = cfg.serverSettings.bindaddress;
     in
     # ipv6:
-    if hasInfix "]:" address then
-      last (splitString "]:" address)
+    if lib.hasInfix "]:" address then
+      lib.last (lib.splitString "]:" address)
     else
     # ipv4:
-    if hasInfix "." address then
-      last (splitString ":" address)
+    if lib.hasInfix "." address then
+      lib.last (lib.splitString ":" address)
     # default is 8443
     else
       throw "Address not parseable as IPv4 nor IPv6.";
 in
 {
   options.services.kanidm = {
-    enableClient = mkEnableOption "the Kanidm client";
-    enableServer = mkEnableOption "the Kanidm server";
-    enablePam = mkEnableOption "the Kanidm PAM and NSS integration";
+    enableClient = lib.mkEnableOption "the Kanidm client";
+    enableServer = lib.mkEnableOption "the Kanidm server";
+    enablePam = lib.mkEnableOption "the Kanidm PAM and NSS integration";
 
     package = lib.mkPackageOption pkgs "kanidm" {
       example = "kanidm_1_4";
@@ -399,7 +366,7 @@ in
           dangerous when used with an external URL.
         '';
         type = lib.types.bool;
-        default = hasPrefix "https://localhost:" cfg.provision.instanceUrl;
+        default = lib.hasPrefix "https://localhost:" cfg.provision.instanceUrl;
         defaultText = ''hasPrefix "https://localhost:" cfg.provision.instanceUrl'';
       };
 
@@ -435,19 +402,19 @@ in
         description = "Provisioning of kanidm groups";
         default = { };
         type = lib.types.attrsOf (
-          types.submodule (groupSubmod: {
+          lib.types.submodule (groupSubmod: {
             options = {
               present = mkPresentOption "group";
 
               members = lib.mkOption {
                 description = "List of kanidm entities (persons, groups, ...) which are part of this group.";
                 type = lib.types.listOf lib.types.str;
-                apply = unique;
+                apply = lib.unique;
                 default = [ ];
               };
             };
-            config.members = concatLists (
-              flip mapAttrsToList cfg.provision.persons (
+            config.members = lib.concatLists (
+              lib.flip lib.mapAttrsToList cfg.provision.persons (
                 person: personCfg:
                 lib.optional (
                   personCfg.present && builtins.elem groupSubmod.config._module.args.name personCfg.groups
@@ -462,7 +429,7 @@ in
         description = "Provisioning of kanidm persons";
         default = { };
         type = lib.types.attrsOf (
-          types.submodule {
+          lib.types.submodule {
             options = {
               present = mkPresentOption "person";
 
@@ -489,7 +456,7 @@ in
               groups = lib.mkOption {
                 description = "List of groups this person should belong to.";
                 type = lib.types.listOf lib.types.str;
-                apply = unique;
+                apply = lib.unique;
                 default = [ ];
               };
             };
@@ -501,7 +468,7 @@ in
         description = "Provisioning of oauth2 resource servers";
         default = { };
         type = lib.types.attrsOf (
-          types.submodule {
+          lib.types.submodule {
             options = {
               present = mkPresentOption "oauth2 resource server";
 
@@ -521,9 +488,9 @@ in
                 description = "The redirect URL of the service. These need to exactly match the OAuth2 redirect target";
                 type =
                   let
-                    originStrType = types.strMatching ".*://.*$";
+                    originStrType = lib.types.strMatching ".*://.*$";
                   in
-                  types.either originStrType (types.nonEmptyListOf originStrType);
+                  lib.types.either originStrType (lib.types.nonEmptyListOf originStrType);
                 example = "https://someservice.example.com/auth/login";
               };
 
@@ -576,7 +543,7 @@ in
                   Maps kanidm groups to returned oauth scopes.
                   See [Scope Relations](https://kanidm.github.io/kanidm/stable/integrations/oauth2.html#scope-relationships) for more information.
                 '';
-                type = lib.types.attrsOf (types.listOf types.str);
+                type = lib.types.attrsOf (lib.types.listOf lib.types.str);
                 default = { };
               };
 
@@ -585,7 +552,7 @@ in
                   Maps kanidm groups to additionally returned oauth scopes.
                   See [Scope Relations](https://kanidm.github.io/kanidm/stable/integrations/oauth2.html#scope-relationships) for more information.
                 '';
-                type = lib.types.attrsOf (types.listOf types.str);
+                type = lib.types.attrsOf (lib.types.listOf lib.types.str);
                 default = { };
               };
 
@@ -602,7 +569,7 @@ in
                 '';
                 default = { };
                 type = lib.types.attrsOf (
-                  types.submodule {
+                  lib.types.submodule {
                     options = {
                       joinType = lib.mkOption {
                         description = ''
@@ -620,7 +587,7 @@ in
                       valuesByGroup = lib.mkOption {
                         description = "Maps kanidm groups to values for the claim.";
                         default = { };
-                        type = lib.types.attrsOf (types.listOf types.str);
+                        type = lib.types.attrsOf (lib.types.listOf lib.types.str);
                       };
                     };
                   }
@@ -637,22 +604,22 @@ in
     assertions =
       let
         entityList =
-          type: attrs: flip mapAttrsToList (filterPresent attrs) (name: _: { inherit type name; });
+          type: attrs: lib.flip lib.mapAttrsToList (filterPresent attrs) (name: _: { inherit type name; });
         entities =
           entityList "group" cfg.provision.groups
           ++ entityList "person" cfg.provision.persons
           ++ entityList "oauth2" cfg.provision.systems.oauth2;
 
         # Accumulate entities by name. Track corresponding entity types for later duplicate check.
-        entitiesByName = foldl' (
+        entitiesByName = lib.foldl' (
           acc: { type, name }: acc // { ${name} = (acc.${name} or [ ]) ++ [ type ]; }
         ) { } entities;
 
         assertGroupsKnown =
           opt: groups:
           let
-            knownGroups = attrNames (filterPresent cfg.provision.groups);
-            unknownGroups = subtractLists knownGroups groups;
+            knownGroups = lib.attrNames (filterPresent cfg.provision.groups);
+            unknownGroups = lib.subtractLists knownGroups groups;
           in
           {
             assertion = (cfg.enableServer && cfg.provision.enable) -> unknownGroups == [ ];
@@ -662,7 +629,7 @@ in
         assertEntitiesKnown =
           opt: entities:
           let
-            unknownEntities = subtractLists (attrNames entitiesByName) entities;
+            unknownEntities = lib.subtractLists (lib.attrNames entitiesByName) entities;
           in
           {
             assertion = (cfg.enableServer && cfg.provision.enable) -> unknownEntities == [ ];
@@ -674,7 +641,7 @@ in
           assertion =
             !cfg.enableServer
             || ((cfg.serverSettings.tls_chain or null) == null)
-            || (!isStorePath cfg.serverSettings.tls_chain);
+            || (!lib.isStorePath cfg.serverSettings.tls_chain);
           message = ''
             <option>services.kanidm.serverSettings.tls_chain</option> points to
             a file in the Nix store. You should use a quoted absolute path to
@@ -685,7 +652,7 @@ in
           assertion =
             !cfg.enableServer
             || ((cfg.serverSettings.tls_key or null) == null)
-            || (!isStorePath cfg.serverSettings.tls_key);
+            || (!lib.isStorePath cfg.serverSettings.tls_key);
           message = ''
             <option>services.kanidm.serverSettings.tls_key</option> points to
             a file in the Nix store. You should use a quoted absolute path to
@@ -731,7 +698,7 @@ in
               && (
                 cfg.provision.adminPasswordFile != null
                 || cfg.provision.idmAdminPasswordFile != null
-                || any (x: x.basicSecretFile != null) (lib.attrValues (filterPresent cfg.provision.systems.oauth2))
+                || lib.any (x: x.basicSecretFile != null) (lib.attrValues (filterPresent cfg.provision.systems.oauth2))
               )
             )
             -> cfg.package.enableSecretProvisioning;
@@ -744,48 +711,48 @@ in
         (
           let
             # Filter all names that occurred in more than one entity type.
-            duplicateNames = filterAttrs (_: v: builtins.length v > 1) entitiesByName;
+            duplicateNames = lib.filterAttrs (_: v: builtins.length v > 1) entitiesByName;
           in
           {
             assertion = cfg.provision.enable -> duplicateNames == { };
             message = ''
               services.kanidm.provision requires all entity names (group, person, oauth2, ...) to be unique!
-              ${concatLines (
-                mapAttrsToList (name: xs: "  - '${name}' used as: ${toString xs}") duplicateNames
+              ${lib.concatLines (
+                lib.mapAttrsToList (name: xs: "  - '${name}' used as: ${toString xs}") duplicateNames
               )}'';
           }
         )
       ]
-      ++ flip mapAttrsToList (filterPresent cfg.provision.persons) (
+      ++ lib.flip lib.mapAttrsToList (filterPresent cfg.provision.persons) (
         person: personCfg:
         assertGroupsKnown "services.kanidm.provision.persons.${person}.groups" personCfg.groups
       )
-      ++ flip mapAttrsToList (filterPresent cfg.provision.groups) (
+      ++ lib.flip lib.mapAttrsToList (filterPresent cfg.provision.groups) (
         group: groupCfg:
         assertEntitiesKnown "services.kanidm.provision.groups.${group}.members" groupCfg.members
       )
-      ++ concatLists (
-        flip mapAttrsToList (filterPresent cfg.provision.systems.oauth2) (
+      ++ lib.concatLists (
+        lib.flip lib.mapAttrsToList (filterPresent cfg.provision.systems.oauth2) (
           oauth2: oauth2Cfg:
           [
             (assertGroupsKnown "services.kanidm.provision.systems.oauth2.${oauth2}.scopeMaps" (
-              attrNames oauth2Cfg.scopeMaps
+              lib.attrNames oauth2Cfg.scopeMaps
             ))
             (assertGroupsKnown "services.kanidm.provision.systems.oauth2.${oauth2}.supplementaryScopeMaps" (
-              attrNames oauth2Cfg.supplementaryScopeMaps
+              lib.attrNames oauth2Cfg.supplementaryScopeMaps
             ))
           ]
-          ++ concatLists (
-            flip mapAttrsToList oauth2Cfg.claimMaps (
+          ++ lib.concatLists (
+            lib.flip lib.mapAttrsToList oauth2Cfg.claimMaps (
               claim: claimCfg: [
                 (assertGroupsKnown "services.kanidm.provision.systems.oauth2.${oauth2}.claimMaps.${claim}.valuesByGroup" (
-                  attrNames claimCfg.valuesByGroup
+                  lib.attrNames claimCfg.valuesByGroup
                 ))
                 # At least one group must map to a value in each claim map
                 {
                   assertion =
                     (cfg.provision.enable && cfg.enableServer)
-                    -> any (xs: xs != [ ]) (lib.attrValues claimCfg.valuesByGroup);
+                    -> lib.any (xs: xs != [ ]) (lib.attrValues claimCfg.valuesByGroup);
                   message = "services.kanidm.provision.systems.oauth2.${oauth2}.claimMaps.${claim} does not specify any values for any group";
                 }
                 # Public clients cannot define a basic secret
@@ -865,9 +832,9 @@ in
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
           # This would otherwise override the CAP_NET_BIND_SERVICE capability.
-          PrivateUsers = mkForce false;
+          PrivateUsers = lib.mkForce false;
           # Port needs to be exposed to the host network
-          PrivateNetwork = mkForce false;
+          PrivateNetwork = lib.mkForce false;
           RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
@@ -910,7 +877,7 @@ in
             "/run/kanidm-unixd:/var/run/kanidm-unixd"
           ];
           # Needs to connect to kanidmd
-          PrivateNetwork = mkForce false;
+          PrivateNetwork = lib.mkForce false;
           RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
diff --git a/nixos/modules/services/security/torsocks.nix b/nixos/modules/services/security/torsocks.nix
index 4e36bb7add37..e556ab44e1e2 100644
--- a/nixos/modules/services/security/torsocks.nix
+++ b/nixos/modules/services/security/torsocks.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 let
   cfg = config.services.tor.torsocks;
-  lib.optionalNullStr = b: v: lib.optionalString (b != null) v;
+  optionalNullStr = b: v: lib.optionalString (b != null) v;
 
   configFile = server: ''
     TorAddress ${toString (lib.head (lib.splitString ":" server))}
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index cbd8af7bfaff..25ba998c908a 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -13,8 +13,6 @@ let
     serviceDirectories = cfg.packages;
   };
 
-  inherit (lib) lib.mkOption mkEnableOption mkIf mkMerge types;
-
 in
 
 {
@@ -84,7 +82,7 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable (mkMerge [
+  config = lib.mkIf cfg.enable (lib.mkMerge [
     {
       environment.etc."dbus-1".source = configDir;
 
diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 34947bebfb8b..13a128e1adbf 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -7,19 +7,6 @@
 
 let
   cfg = config.services.earlyoom;
-
-  inherit (lib)
-    literalExpression
-    mkDefault
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    mkRemovedOptionModule
-    lib.optionalString
-    lib.optionals
-    types
-    ;
 in
 {
   meta = {
@@ -48,7 +35,7 @@ in
     };
 
     freeMemKillThreshold = lib.mkOption {
-      type = lib.types.nullOr (types.ints.between 1 100);
+      type = lib.types.nullOr (lib.types.ints.between 1 100);
       default = null;
       description = ''
         Minimum available memory (in percent) before sending SIGKILL.
@@ -69,7 +56,7 @@ in
     };
 
     freeSwapKillThreshold = lib.mkOption {
-      type = lib.types.nullOr (types.ints.between 1 100);
+      type = lib.types.nullOr (lib.types.ints.between 1 100);
       default = null;
       description = ''
         Minimum free swap space (in percent) before sending SIGKILL.
diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
index f4939e55a428..6035d8706a74 100644
--- a/nixos/modules/services/system/kerberos/default.nix
+++ b/nixos/modules/services/system/kerberos/default.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-  inherit (lib) lib.mkOption types;
   cfg = config.services.kerberos_server;
   inherit (config.security.krb5) package;
 
diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
index 4c56c082b725..414fbbcdd0be 100644
--- a/nixos/modules/services/system/swapspace.nix
+++ b/nixos/modules/services/system/swapspace.nix
@@ -7,13 +7,6 @@
 }:
 let
   cfg = config.services.swapspace;
-  inherit (lib)
-    types
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    mkEnableOption
-    ;
   inherit (pkgs)
     makeWrapper
     runCommand
diff --git a/nixos/modules/services/torrent/bitmagnet.nix b/nixos/modules/services/torrent/bitmagnet.nix
index b09316807cc2..cd8d234e1f9a 100644
--- a/nixos/modules/services/torrent/bitmagnet.nix
+++ b/nixos/modules/services/torrent/bitmagnet.nix
@@ -6,22 +6,6 @@
 }:
 let
   cfg = config.services.bitmagnet;
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    lib.optional
-    ;
-  inherit (lib.types)
-    bool
-    int
-    port
-    str
-    submodule
-    ;
-  inherit (lib.generators) toYAML;
-
   freeformType = (pkgs.formats.yaml { }).type;
 in
 {
@@ -29,23 +13,23 @@ in
     enable = lib.mkEnableOption "Bitmagnet service";
     useLocalPostgresDB = lib.mkOption {
       description = "Use a local postgresql database, create user and database";
-      type = bool;
+      type = lib.types.bool;
       default = true;
     };
     settings = lib.mkOption {
       description = "Bitmagnet configuration (https://bitmagnet.io/setup/configuration.html).";
       default = { };
-      type = submodule {
+      type = lib.types.submodule {
         inherit freeformType;
         options = {
           http_server = lib.mkOption {
             default = { };
             description = "HTTP server settings";
-            type = submodule {
+            type = lib.types.submodule {
               inherit freeformType;
               options = {
                 port = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   default = ":3333";
                   description = "HTTP server listen port";
                 };
@@ -55,11 +39,11 @@ in
           dht_server = lib.mkOption {
             default = { };
             description = "DHT server settings";
-            type = submodule {
+            type = lib.types.submodule {
               inherit freeformType;
               options = {
                 port = lib.mkOption {
-                  type = port;
+                  type = lib.types.port;
                   default = 3334;
                   description = "DHT listen port";
                 };
@@ -69,26 +53,26 @@ in
           postgres = lib.mkOption {
             default = { };
             description = "PostgreSQL database configuration";
-            type = submodule {
+            type = lib.types.submodule {
               inherit freeformType;
               options = {
                 host = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   default = "";
                   description = "Address, hostname or Unix socket path of the database server";
                 };
                 name = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   default = "bitmagnet";
                   description = "Database name to connect to";
                 };
                 user = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   default = "";
                   description = "User to connect as";
                 };
                 password = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   default = "";
                   description = "Password for database user";
                 };
@@ -101,23 +85,23 @@ in
     package = lib.mkPackageOption pkgs "bitmagnet" { };
     user = lib.mkOption {
       description = "User running bitmagnet";
-      type = str;
+      type = lib.types.str;
       default = "bitmagnet";
     };
     group = lib.mkOption {
       description = "Group of user running bitmagnet";
-      type = str;
+      type = lib.types.str;
       default = "bitmagnet";
     };
     openFirewall = lib.mkOption {
       description = "Open DHT ports in firewall";
-      type = bool;
+      type = lib.types.bool;
       default = false;
     };
   };
   config = lib.mkIf cfg.enable {
     environment.etc."xdg/bitmagnet/config.yml" = {
-      text = toYAML { } cfg.settings;
+      text = lib.generators.toYAML { } cfg.settings;
       mode = "0440";
       user = cfg.user;
       group = cfg.group;
diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index ba2be04dde30..e52c7d36a5d2 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -7,23 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    mkRenamedOptionModule
-    mkAliasOptionModuleMD
-    mkEnableOption
-    lib.mkOption
-    types
-    literalExpression
-    mkPackageOption
-    mkIf
-    lib.optionalString
-    lib.optional
-    mkDefault
-    escapeShellArgs
-    lib.optionalAttrs
-    mkMerge
-    ;
-
   cfg = config.services.transmission;
   opt = options.services.transmission;
   inherit (config.environment) etc;
@@ -51,7 +34,7 @@ in
         "rpc-port"
       ]
     )
-    (mkAliasOptionModuleMD
+    (lib.mkAliasOptionModuleMD
       [
         "services"
         "transmission"
@@ -176,7 +159,7 @@ in
               description = "Executable to be run at torrent completion.";
             };
             umask = lib.mkOption {
-              type = lib.types.either types.int types.str;
+              type = lib.types.either lib.types.int lib.types.str;
               default = if cfg.package == pkgs.transmission_3 then 18 else "022";
               defaultText = lib.literalExpression "if cfg.package == pkgs.transmission_3 then 18 else \"022\"";
               description = ''
@@ -298,11 +281,11 @@ in
         '';
       };
 
-      openPeerPorts = mkEnableOption "opening of the peer port(s) in the firewall";
+      openPeerPorts = lib.mkEnableOption "opening of the peer port(s) in the firewall";
 
-      openRPCPort = mkEnableOption "opening of the RPC port in the firewall";
+      openRPCPort = lib.mkEnableOption "opening of the RPC port in the firewall";
 
-      performanceNetParameters = mkEnableOption "performance tweaks" // {
+      performanceNetParameters = lib.mkEnableOption "performance tweaks" // {
         description = ''
           Whether to enable tweaking of kernel parameters
           to open many more connections at the same time.
diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
index 38b2eed11a86..c829497c236f 100644
--- a/nixos/modules/services/tracing/tempo.nix
+++ b/nixos/modules/services/tracing/tempo.nix
@@ -6,13 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    types
-    ;
-
   cfg = config.services.tempo;
 
   settingsFormat = pkgs.formats.yaml { };
diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 7298273923ba..893b0d57b4fc 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -5,15 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    mapAttrs
-    mkIf
-    lib.mkOption
-    lib.optional
-    lib.optionals
-    types
-    ;
-
   cfg = config.services.kmscon;
 
   autologinArg = lib.optionalString (cfg.autologinUser != null) "-f ${cfg.autologinUser}";
@@ -50,22 +41,21 @@ in
         default = null;
         example = lib.literalExpression ''[ { name = "Source Code Pro"; package = pkgs.source-code-pro; } ]'';
         type =
-          with lib.types;
           let
-            fontType = submodule {
+            fontType = lib.types.submodule {
               options = {
                 name = lib.mkOption {
-                  type = str;
+                  type = lib.types.str;
                   description = "Font name, as used by fontconfig.";
                 };
                 package = lib.mkOption {
-                  type = package;
+                  type = lib.types.package;
                   description = "Package providing the font.";
                 };
               };
             };
           in
-          nullOr (nonEmptyListOf fontType);
+          lib.types.nullOr (lib.types.nonEmptyListOf fontType);
       };
 
       useXkbConfig = lib.mkOption {
diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 55680ee7c64e..7104ab19ea07 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -5,30 +5,13 @@
 }:
 
 let
-  inherit (lib)
-    any
-    attrValues
-    converge
-    elem
-    filterAttrsRecursive
-    hasPrefix
-    makeLibraryPath
-    mkDefault
-    mkEnableOption
-    mkPackageOption
-    mkIf
-    lib.mkOption
-    lib.optionalAttrs
-    lib.optionals
-    types;
-
   cfg = config.services.frigate;
 
   format = pkgs.formats.yaml { };
 
-  filteredConfig = converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) cfg.settings;
+  filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! lib.elem v [ null ])) cfg.settings;
 
-  cameraFormat = with lib.types; submodule {
+  cameraFormat = lib.types.submodule {
     freeformType = format.type;
     options = {
       ffmpeg = {
@@ -36,18 +19,18 @@ let
           description = ''
             List of inputs for this camera.
           '';
-          type = listOf (submodule {
+          type = lib.types.listOf (lib.types.submodule {
             freeformType = format.type;
             options = {
               path = lib.mkOption {
-                type = str;
+                type = lib.types.str;
                 example = "rtsp://192.0.2.1:554/rtsp";
                 description = ''
                   Stream URL
                 '';
               };
               roles = lib.mkOption {
-                type = listOf (enum [ "audio" "detect" "record" ]);
+                type = lib.types.listOf (lib.types.enum [ "audio" "detect" "record" ]);
                 example = [ "detect" "record" ];
                 description = ''
                   List of roles for this stream
@@ -103,9 +86,9 @@ let
   '';
 
   # Discover configured detectors for acceleration support
-  detectors = attrValues cfg.settings.detectors or {};
-  withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
-  withCoralPCI =  any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
+  detectors = lib.attrValues cfg.settings.detectors or {};
+  withCoralUSB = lib.any (d: d.type == "edgetpu" && lib.hasPrefix "usb" d.device or "") detectors;
+  withCoralPCI =  lib.any (d: d.type == "edgetpu" && lib.hasPrefix "pci" d.device or "") detectors;
   withCoral = withCoralPCI || withCoralUSB;
 in
 
@@ -566,7 +549,7 @@ in
       } // lib.optionalAttrs (cfg.vaapiDriver != null) {
         LIBVA_DRIVER_NAME = cfg.vaapiDriver;
       } // lib.optionalAttrs withCoral {
-        LD_LIBRARY_PATH = makeLibraryPath (with pkgs; [ libedgetpu ]);
+        LD_LIBRARY_PATH = lib.makeLibraryPath (with pkgs; [ libedgetpu ]);
       };
       path = with pkgs; [
         # unfree:
@@ -591,7 +574,7 @@ in
         Group = "frigate";
         SupplementaryGroups = [ "render" ] ++ lib.optionals withCoral [ "coral" ];
 
-        AmbientCapabilities = lib.optionals (elem cfg.vaapiDriver [ "i965" "iHD" ]) [ "CAP_PERFMON" ]; # for intel_gpu_top
+        AmbientCapabilities = lib.optionals (lib.elem cfg.vaapiDriver [ "i965" "iHD" ]) [ "CAP_PERFMON" ]; # for intel_gpu_top
 
         UMask = "0027";
 
diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 781825a4b8f2..2bba303fa201 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -7,14 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    literalExpression
-    mkEnableOption
-    lib.mkOption
-    mkPackageOption
-    types
-    ;
-
   cfg = config.services.go2rtc;
   opt = options.services.go2rtc;
 
@@ -25,7 +17,7 @@ in
 {
   meta.buildDocsInSandbox = false;
 
-  options.services.go2rtc = with lib.types; {
+  options.services.go2rtc = {
     enable = lib.mkEnableOption "go2rtc streaming server";
 
     package = lib.mkPackageOption pkgs "go2rtc" { };
@@ -37,13 +29,13 @@ in
 
         See the [wiki](https://github.com/AlexxIT/go2rtc/wiki/Configuration) for possible configuration options.
       '';
-      type = submodule {
+      type = lib.types.submodule {
         freeformType = format.type;
         options = {
           # https://github.com/AlexxIT/go2rtc/blob/v1.5.0/README.md#module-api
           api = {
             listen = lib.mkOption {
-              type = str;
+              type = lib.types.str;
               default = ":1984";
               example = "127.0.0.1:1984";
               description = ''
@@ -55,7 +47,7 @@ in
           # https://github.com/AlexxIT/go2rtc/blob/v1.5.0/README.md#source-ffmpeg
           ffmpeg = {
             bin = lib.mkOption {
-              type = path;
+              type = lib.types.path;
               default = lib.getExe pkgs.ffmpeg-headless;
               defaultText = lib.literalExpression "lib.getExe pkgs.ffmpeg-headless";
               description = ''
@@ -69,7 +61,7 @@ in
           };
 
           streams = lib.mkOption {
-            type = attrsOf (either str (listOf str));
+            type = lib.types.attrsOf (lib.types.either lib.types.str (lib.types.listOf lib.types.str));
             default = { };
             example = lib.literalExpression ''
               {
diff --git a/nixos/modules/services/video/ustreamer.nix b/nixos/modules/services/video/ustreamer.nix
index a55788e8b763..fd330ed67bca 100644
--- a/nixos/modules/services/video/ustreamer.nix
+++ b/nixos/modules/services/video/ustreamer.nix
@@ -6,16 +6,6 @@
   ...
 }:
 let
-  inherit (lib)
-    getExe
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    lib.optionals
-    types
-    ;
-
   cfg = config.services.ustreamer;
 in
 {
@@ -81,7 +71,7 @@ in
       serviceConfig = {
         ExecStart = utils.escapeSystemdExecArgs (
           [
-            (getExe cfg.package)
+            (lib.getExe cfg.package)
             "--systemd"
           ]
           ++ cfg.extraArgs
diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index 28817be16e81..7c44d619c4d5 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -6,24 +6,6 @@
   ...
 }:
 let
-
-  inherit (lib)
-    attrValues
-    concatStringsSep
-    filterAttrs
-    length
-    listToAttrs
-    literalExpression
-    makeSearchPathOutput
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    nameValuePair
-    lib.optionals
-    types
-    ;
-  inherit (utils) escapeSystemdPath;
-
   cfg = config.services.v4l2-relayd;
 
   kernelPackages = config.boot.kernelPackages;
@@ -165,13 +147,13 @@ in
         };
 
         environment = {
-          GST_PLUGIN_PATH = makeSearchPathOutput "lib" "lib/gstreamer-1.0" (gst ++ instance.extraPackages);
+          GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" (gst ++ instance.extraPackages);
           V4L2_DEVICE_FILE = "/run/v4l2-relayd-${instance.name}/device";
         };
 
         script =
           let
-            appsrcOptions = concatStringsSep "," [
+            appsrcOptions = lib.concatStringsSep "," [
               "caps=video/x-raw"
               "format=${instance.input.format}"
               "width=${toString instance.input.width}"
@@ -207,19 +189,19 @@ in
 
       mkInstanceServices =
         instances:
-        listToAttrs (
+        lib.listToAttrs (
           map (
             instance:
-            nameValuePair "v4l2-relayd-${escapeSystemdPath instance.name}" (mkInstanceService instance)
+            lib.nameValuePair "v4l2-relayd-${utils.escapeSystemdPath instance.name}" (mkInstanceService instance)
           ) instances
         );
 
-      enabledInstances = attrValues (lib.filterAttrs (n: v: v.enable) cfg.instances);
+      enabledInstances = lib.attrValues (lib.filterAttrs (n: v: v.enable) cfg.instances);
 
     in
     {
 
-      boot = lib.mkIf ((length enabledInstances) > 0) {
+      boot = lib.mkIf ((lib.length enabledInstances) > 0) {
         extraModulePackages = [ kernelPackages.v4l2loopback ];
         kernelModules = [ "v4l2loopback" ];
       };
diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 17ec4aea1c9e..ae780484af82 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -5,20 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    mkIf
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    lib.optionalString
-    lib.optionalAttrs
-    isDerivation
-    recursiveUpdate
-    getExe
-    literalExpression
-    types
-    maintainers
-    ;
   cfg = config.services.wivrn;
   configFormat = pkgs.formats.json { };
 
@@ -48,8 +34,8 @@ let
       cfg.config.json.application
   );
   applicationPackage = lib.mkIf applicationCheck applicationAttr;
-  applicationPackageExe = getExe applicationAttr;
-  serverPackageExe = getExe cfg.package;
+  applicationPackageExe = lib.getExe applicationAttr;
+  serverPackageExe = lib.getExe cfg.package;
 
   # Managing strings
   applicationStrings = builtins.tail cfg.config.json.application;
@@ -61,7 +47,7 @@ let
   );
 
   # Manage config file
-  applicationUpdate = recursiveUpdate cfg.config.json (
+  applicationUpdate = lib.recursiveUpdate cfg.config.json (
     lib.optionalAttrs applicationCheck { application = applicationConcat; }
   );
   configFile = configFormat.generate "config.json" applicationUpdate;
@@ -92,9 +78,9 @@ in
 
       package = lib.mkPackageOption pkgs "wivrn" { };
 
-      openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";
+      openFirewall = lib.mkEnableOption "the default ports in the firewall for the WiVRn server";
 
-      defaultRuntime = mkEnableOption ''
+      defaultRuntime = lib.mkEnableOption ''
         WiVRn Monado as the default OpenXR runtime on the system.
         The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.
 
@@ -102,7 +88,7 @@ in
         runtime in a writable XDG_CONFIG_DIRS location like `~/.config`
       '';
 
-      autoStart = mkEnableOption "starting the service by default";
+      autoStart = lib.mkEnableOption "starting the service by default";
 
       monadoEnvironment = lib.mkOption {
         type = lib.types.attrs;
@@ -172,7 +158,7 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = !applicationCheck || isDerivation applicationAttr;
+        assertion = !applicationCheck || lib.isDerivation applicationAttr;
         message = "The application in WiVRn configuration is not a package. Please ensure that the application is a package or that a package is the first element in the list.";
       }
     ];
diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index 9c3c24fea93b..252e2387180e 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -5,16 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    getExe
-    mkDefault
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    types
-    ;
-
   cfg = config.services.actual;
   configFile = formatType.generate "config.json" cfg.settings;
   dataDir = "/var/lib/actual";
@@ -70,7 +60,7 @@ in
       wantedBy = [ "multi-user.target" ];
       environment.ACTUAL_CONFIG_PATH = configFile;
       serviceConfig = {
-        ExecStart = getExe cfg.package;
+        ExecStart = lib.getExe cfg.package;
         DynamicUser = true;
         User = "actual";
         Group = "actual";
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 4d634a268bd4..a10d95c33067 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1,45 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib)
-    any
-    attrsets
-    attrByPath
-    catAttrs
-    collect
-    concatMapStrings
-    concatStringsSep
-    escape
-    escapeShellArg
-    escapeShellArgs
-    hasInfix
-    isAttrs
-    isList
-    isStorePath
-    isString
-    mapAttrs
-    mapAttrsToList
-    lib.optionalString
-    lib.optionals
-    replaceStrings
-    splitString
-    substring
-    versionOlder
-
-    fileContents
-    readFile
-
-    literalExpression
-    literalMD
-    mkBefore
-    mkEnableOption
-    mkIf
-    mkMerge
-    lib.mkOption
-    lib.mkOptionType
-    mkPackageOption
-    types;
-
   cfg = config.services.akkoma;
   ex = cfg.config;
   db = ex.":pleroma"."Pleroma.Repo";
@@ -53,17 +14,17 @@ let
     mkTuple;
 
   isConfined = config.systemd.services.akkoma.confinement.enable;
-  hasSmtp = (attrByPath [ ":pleroma" "Pleroma.Emails.Mailer" "adapter" "value" ] null ex) == "Swoosh.Adapters.SMTP";
+  hasSmtp = (lib.attrByPath [ ":pleroma" "Pleroma.Emails.Mailer" "adapter" "value" ] null ex) == "Swoosh.Adapters.SMTP";
 
-  isAbsolutePath = v: isString v && substring 0 1 v == "/";
-  isSecret = v: isAttrs v && v ? _secret && isAbsolutePath v._secret;
+  isAbsolutePath = v: lib.isString v && lib.substring 0 1 v == "/";
+  isSecret = v: lib.isAttrs v && v ? _secret && isAbsolutePath v._secret;
 
-  absolutePath = with lib.types; lib.mkOptionType {
+  absolutePath = lib.mkOptionType {
     name = "absolutePath";
     description = "absolute path";
     descriptionClass = "noun";
     check = isAbsolutePath;
-    inherit (str) merge;
+    inherit (lib.types.str) merge;
   };
 
   secret = lib.mkOptionType {
@@ -76,12 +37,12 @@ let
     };
   };
 
-  ipAddress = with lib.types; lib.mkOptionType {
+  ipAddress = lib.mkOptionType {
     name = "ipAddress";
     description = "IPv4 or IPv6 address";
     descriptionClass = "conjunction";
-    check = x: str.check x && builtins.match "[.0-9:A-Fa-f]+" x != null;
-    inherit (str) merge;
+    check = x: lib.types.str.check x && builtins.match "[.0-9:A-Fa-f]+" x != null;
+    inherit (lib.types.str) merge;
   };
 
   elixirValue = let
@@ -117,19 +78,19 @@ let
 
   replaceSec = let
     replaceSec' = { }@args: v:
-      if isAttrs v
+      if lib.isAttrs v
         then if v ? _secret
           then if isAbsolutePath v._secret
             then sha256 v._secret
             else abort "Invalid secret path (_secret = ${v._secret})"
-          else mapAttrs (_: val: replaceSec' args val) v
-        else if isList v
+          else lib.mapAttrs (_: val: replaceSec' args val) v
+        else if lib.isList v
           then map (replaceSec' args) v
           else v;
     in replaceSec' { };
 
   # Erlang/Elixir uses a somewhat special format for IP addresses
-  erlAddr = addr: fileContents
+  erlAddr = addr: lib.fileContents
     (pkgs.runCommand addr {
       nativeBuildInputs = [ cfg.package.elixirPackage ];
       code = ''
@@ -143,7 +104,7 @@ let
 
   configFile = format.generate "config.exs"
     (replaceSec
-      (attrsets.updateManyAttrsByPath [{
+      (lib.attrsets.updateManyAttrsByPath [{
         path = [ ":pleroma" "Pleroma.Web.Endpoint" "http" "ip" ];
         update = addr:
           if isAbsolutePath addr
@@ -179,7 +140,7 @@ let
     '';
   };
 
-  secretPaths = catAttrs "_secret" (collect isSecret cfg.config);
+  secretPaths = lib.catAttrs "_secret" (lib.collect isSecret cfg.config);
 
   vapidKeygen = pkgs.writeText "vapidKeygen.exs" ''
     [public_path, private_path] = System.argv()
@@ -230,7 +191,7 @@ let
       trap 'rm -f "$tmp"' EXIT TERM
 
       cat ${lib.escapeShellArg configFile} >"$tmp"
-      ${concatMapStrings (file: ''
+      ${lib.concatMapStrings (file: ''
         replace-secret ${lib.escapeShellArgs [ (sha256 file) file ]} "$tmp"
       '') secretPaths}
 
@@ -241,15 +202,15 @@ let
   };
 
   pgpass = let
-    esc = escape [ ":" ''\'' ];
+    esc = lib.escape [ ":" ''\'' ];
   in if (cfg.initDb.password != null)
     then pkgs.writeText "pgpass.conf" ''
       *:*:*${esc cfg.initDb.username}:${esc (sha256 cfg.initDb.password._secret)}
     ''
     else null;
 
-  escapeSqlId = x: ''"${replaceStrings [ ''"'' ] [ ''""'' ] x}"'';
-  escapeSqlStr = x: "'${replaceStrings [ "'" ] [ "''" ] x}'";
+  escapeSqlId = x: ''"${lib.replaceStrings [ ''"'' ] [ ''""'' ] x}"'';
+  escapeSqlStr = x: "'${lib.replaceStrings [ "'" ] [ "''" ] x}'";
 
   setupSql = pkgs.writeText "setup.psql" ''
     \set ON_ERROR_STOP on
@@ -327,7 +288,7 @@ let
         AKKOMA_CONFIG_PATH="''${RUNTIME_DIRECTORY%%:*}/config.exs" \
         ERL_EPMD_ADDRESS="${cfg.dist.address}" \
         ERL_EPMD_PORT="${toString cfg.dist.epmdPort}" \
-        ERL_FLAGS=${lib.escapeShellArg (escapeShellArgs ([
+        ERL_FLAGS=${lib.escapeShellArg (lib.escapeShellArgs ([
           "-kernel" "inet_dist_use_interface" (erlAddr cfg.dist.address)
           "-kernel" "inet_dist_listen_min" (toString cfg.dist.portMin)
           "-kernel" "inet_dist_listen_max" (toString cfg.dist.portMax)
@@ -385,13 +346,13 @@ let
   staticFiles = pkgs.runCommand "akkoma-static" {
     preferLocalBuild = true;
   } ''
-    ${lib.concatStringsSep "\n" (mapAttrsToList (key: val: ''
+    ${lib.concatStringsSep "\n" (lib.mapAttrsToList (key: val: ''
       mkdir -p $out/frontends/${lib.escapeShellArg val.name}/
       ln -s ${lib.escapeShellArg val.package} $out/frontends/${lib.escapeShellArg val.name}/${lib.escapeShellArg val.ref}
     '') cfg.frontends)}
 
     ${lib.optionalString (cfg.extraStatic != null)
-      (lib.concatStringsSep "\n" (mapAttrsToList (key: val: ''
+      (lib.concatStringsSep "\n" (lib.mapAttrsToList (key: val: ''
         mkdir -p "$out/$(dirname ${lib.escapeShellArg key})"
         ln -s ${lib.escapeShellArg val} $out/${lib.escapeShellArg key}
       '') cfg.extraStatic))}
@@ -662,7 +623,7 @@ in {
                 static_dir = lib.mkOption {
                   type = lib.types.path;
                   default = toString staticFiles;
-                  defaultText = literalMD ''
+                  defaultText = lib.literalMD ''
                     Derivation gathering the following paths into a directory:
 
                     - [{option}`services.akkoma.frontends`](#opt-services.akkoma.frontends)
@@ -818,7 +779,7 @@ in {
               in {
                 base_url = lib.mkOption {
                     type = lib.types.nonEmptyStr;
-                    default = if versionOlder config.system.stateVersion "24.05"
+                    default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
                               else null;
                     defaultText = lib.literalExpression ''
@@ -835,7 +796,7 @@ in {
 
               ":frontends" = lib.mkOption {
                 type = elixirValue;
-                default = mapAttrs
+                default = lib.mapAttrs
                   (key: val: mkMap { name = val.name; ref = val.ref; })
                   cfg.frontends;
                 defaultText = lib.literalExpression ''
@@ -864,8 +825,8 @@ in {
                     '';
                 };
                 base_url = lib.mkOption {
-                    type = lib.types.nullOr types.nonEmptyStr;
-                    default = if versionOlder config.system.stateVersion "24.05"
+                    type = lib.types.nullOr lib.types.nonEmptyStr;
+                    default = if lib.versionOlder config.system.stateVersion "24.05"
                               then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}"
                               else null;
                     defaultText = lib.literalExpression ''
@@ -1033,7 +994,7 @@ in {
         RemainAfterExit = true;
         UMask = "0077";
 
-        RuntimeDirectory = mkBefore "akkoma";
+        RuntimeDirectory = lib.mkBefore "akkoma";
 
         ExecStart = lib.mkMerge [
           (lib.mkIf (cfg.dist.cookie == null) [ genScript ])
@@ -1102,11 +1063,11 @@ in {
 
         BindPaths = [ "${uploadDir}:${uploadDir}:norbind" ];
         BindReadOnlyPaths = lib.mkMerge [
-          (lib.mkIf (!isStorePath staticDir) [ "${staticDir}:${staticDir}:norbind" ])
-          (lib.mkIf isConfined (mkMerge [
+          (lib.mkIf (!lib.isStorePath staticDir) [ "${staticDir}:${staticDir}:norbind" ])
+          (lib.mkIf isConfined (lib.mkMerge [
             [ "/etc/hosts" "/etc/resolv.conf" ]
-            (lib.mkIf (isStorePath staticDir) (map (dir: "${dir}:${dir}:norbind")
-              (splitString "\n" (readFile ((pkgs.closureInfo { rootPaths = staticDir; }) + "/store-paths")))))
+            (lib.mkIf (lib.isStorePath staticDir) (map (dir: "${dir}:${dir}:norbind")
+              (lib.splitString "\n" (lib.readFile ((pkgs.closureInfo { rootPaths = staticDir; }) + "/store-paths")))))
             (lib.mkIf (db ? socket_dir) [ "${db.socket_dir}:${db.socket_dir}:norbind" ])
             (lib.mkIf (db ? socket) [ "${db.socket}:${db.socket}:norbind" ])
           ]))
@@ -1141,7 +1102,7 @@ in {
         RemoveIPC = true;
 
         CapabilityBoundingSet = lib.mkIf
-          (any (port: port > 0 && port < 1024)
+          (lib.any (port: port > 0 && port < 1024)
             [ web.http.port cfg.dist.epmdPort cfg.dist.portMin ])
           [ "CAP_NET_BIND_SERVICE" ];
 
@@ -1153,7 +1114,7 @@ in {
         DevicePolicy = "closed";
 
         # SMTP adapter uses dynamic port 0 binding, which is incompatible with bind address filtering
-        SocketBindAllow = lib.mkIf (!hasSmtp) (mkMerge [
+        SocketBindAllow = lib.mkIf (!hasSmtp) (lib.mkMerge [
           [ "tcp:${toString cfg.dist.epmdPort}" "tcp:${toString cfg.dist.portMin}-${toString cfg.dist.portMax}" ]
           (lib.mkIf (web.http.port != 0) [ "tcp:${toString web.http.port}" ])
         ]);
@@ -1174,7 +1135,7 @@ in {
           proxyPass =
             if isAbsolutePath web.http.ip
               then "http://unix:${web.http.ip}"
-              else if hasInfix ":" web.http.ip
+              else if lib.hasInfix ":" web.http.ip
                 then "http://[${web.http.ip}]:${toString web.http.port}"
                 else "http://${web.http.ip}:${toString web.http.port}";
 
diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index f86b9cbc0124..1d6dfee4cca3 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -37,8 +37,6 @@ let
     "packs" = pkgs.linkFarm "packs" cfg.resourcepacks;
     "addons" = addonsFolder;
   };
-
-  inherit (lib) lib.mkOption;
 in
 {
   imports = [
diff --git a/nixos/modules/services/web-apps/c2fmzq-server.nix b/nixos/modules/services/web-apps/c2fmzq-server.nix
index 601c0060fda1..d43fd40d9c96 100644
--- a/nixos/modules/services/web-apps/c2fmzq-server.nix
+++ b/nixos/modules/services/web-apps/c2fmzq-server.nix
@@ -6,13 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    types
-    ;
-
   cfg = config.services.c2fmzq-server;
 
   argsFormat = {
diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 3170269c0ae2..41b566ad1fbc 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -2,8 +2,6 @@
 
 let
   cfg = config.services.calibre-web;
-
-  inherit (lib) concatStringsSep mkEnableOption mkIf lib.mkOption lib.optional lib.optionalString types;
 in
 {
   options = {
@@ -75,7 +73,7 @@ in
           '';
         };
 
-        enableKepubify = mkEnableOption "kebup conversion support";
+        enableKepubify = lib.mkEnableOption "kebup conversion support";
 
         enableBookUploading = lib.mkOption {
           type = lib.types.bool;
@@ -112,7 +110,7 @@ in
       gdriveDb = "/var/lib/${cfg.dataDir}/gdrive.db";
       calibreWebCmd = "${cfg.package}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
 
-      settings = concatStringsSep ", " (
+      settings = lib.concatStringsSep ", " (
         [
           "config_port = ${toString cfg.listen.port}"
           "config_uploading = ${if cfg.options.enableBookUploading then "1" else "0"}"
diff --git a/nixos/modules/services/web-apps/crabfit.nix b/nixos/modules/services/web-apps/crabfit.nix
index dcafb70ba858..252f6f9094cf 100644
--- a/nixos/modules/services/web-apps/crabfit.nix
+++ b/nixos/modules/services/web-apps/crabfit.nix
@@ -6,21 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    literalExpression
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    ;
-
-  inherit (lib.types)
-    attrsOf
-    package
-    port
-    str
-    ;
-
   cfg = config.services.crabfit;
 in
 
@@ -33,7 +18,7 @@ in
 
       finalDrv = lib.mkOption {
         readOnly = true;
-        type = package;
+        type = lib.types.package;
         default = cfg.frontend.package.override {
           api_url = "https://${cfg.api.host}";
           frontend_url = cfg.frontend.host;
@@ -52,7 +37,7 @@ in
       };
 
       environment = lib.mkOption {
-        type = attrsOf str;
+        type = lib.types.attrsOf lib.types.str;
         default = { };
         description = ''
           Environment variables for the crabfit frontend.
@@ -60,14 +45,14 @@ in
       };
 
       host = lib.mkOption {
-        type = str;
+        type = lib.types.str;
         description = ''
           The hostname of the frontend.
         '';
       };
 
       port = lib.mkOption {
-        type = port;
+        type = lib.types.port;
         default = 3001;
         description = ''
           The internal listening port of the frontend.
@@ -79,7 +64,7 @@ in
       package = lib.mkPackageOption pkgs "crabfit-api" { };
 
       environment = lib.mkOption {
-        type = attrsOf str;
+        type = lib.types.attrsOf lib.types.str;
         default = { };
         description = ''
           Environment variables for the crabfit API.
@@ -87,14 +72,14 @@ in
       };
 
       host = lib.mkOption {
-        type = str;
+        type = lib.types.str;
         description = ''
           The hostname of the API.
         '';
       };
 
       port = lib.mkOption {
-        type = port;
+        type = lib.types.port;
         default = 3000;
         description = ''
           The internal listening port of the API.
diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
index a1a67c4912df..d32af5d086d3 100644
--- a/nixos/modules/services/web-apps/cryptpad.nix
+++ b/nixos/modules/services/web-apps/cryptpad.nix
@@ -8,14 +8,6 @@
 let
   cfg = config.services.cryptpad;
 
-  inherit (lib)
-    mkIf
-    mkMerge
-    lib.mkOption
-    strings
-    types
-    ;
-
   # The Cryptpad configuration file isn't JSON, but a JavaScript source file that assigns a JSON value
   # to a variable.
   cryptpadConfigFile = builtins.toFile "cryptpad_config.js" ''
@@ -23,12 +15,12 @@ let
   '';
 
   # Derive domain names for Nginx configuration from Cryptpad configuration
-  mainDomain = strings.removePrefix "https://" cfg.settings.httpUnsafeOrigin;
+  mainDomain = lib.strings.removePrefix "https://" cfg.settings.httpUnsafeOrigin;
   sandboxDomain =
     if cfg.settings.httpSafeOrigin == null then
       mainDomain
     else
-      strings.removePrefix "https://" cfg.settings.httpSafeOrigin;
+      lib.strings.removePrefix "https://" cfg.settings.httpSafeOrigin;
 
 in
 {
@@ -129,7 +121,7 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable (mkMerge [
+  config = lib.mkIf cfg.enable (lib.mkMerge [
     {
       systemd.services.cryptpad = {
         description = "Cryptpad service";
@@ -252,12 +244,12 @@ in
           message = "services.cryptpad.settings.httpUnsafeOrigin is required";
         }
         {
-          assertion = strings.hasPrefix "https://" cfg.settings.httpUnsafeOrigin;
+          assertion = lib.strings.hasPrefix "https://" cfg.settings.httpUnsafeOrigin;
           message = "services.cryptpad.settings.httpUnsafeOrigin must start with https://";
         }
         {
           assertion =
-            cfg.settings.httpSafeOrigin == null || strings.hasPrefix "https://" cfg.settings.httpSafeOrigin;
+            cfg.settings.httpSafeOrigin == null || lib.strings.hasPrefix "https://" cfg.settings.httpSafeOrigin;
           message = "services.cryptpad.settings.httpSafeOrigin must start with https:// (or be unset)";
         }
       ];
diff --git a/nixos/modules/services/web-apps/dashy.nix b/nixos/modules/services/web-apps/dashy.nix
index 4d0ed657e626..87062dd5783c 100644
--- a/nixos/modules/services/web-apps/dashy.nix
+++ b/nixos/modules/services/web-apps/dashy.nix
@@ -5,13 +5,6 @@
   ...
 }:
 let
-  inherit (lib.types) package str;
-  inherit (lib)
-    mkIf
-    lib.mkOption
-    mkEnableOption
-    mkPackageOption
-    ;
   cfg = config.services.dashy;
 in
 {
@@ -28,7 +21,7 @@ in
     '';
 
     virtualHost = {
-      enableNginx = mkEnableOption "a virtualhost to serve dashy through nginx";
+      enableNginx = lib.mkEnableOption "a virtualhost to serve dashy through nginx";
 
       domain = lib.mkOption {
         description = ''
@@ -43,7 +36,7 @@ in
           services.nginx.virtualHosts."example.com".listen = [ ... ]
           ```
         '';
-        type = str;
+        type = lib.types.str;
       };
     };
 
@@ -58,7 +51,7 @@ in
         then cfg.package.override {inherit (cfg) settings;}
         else cfg.package;
       '';
-      type = package;
+      type = lib.types.package;
       description = ''
         Final derivation containing the fully built static files
       '';
diff --git a/nixos/modules/services/web-apps/documize.nix b/nixos/modules/services/web-apps/documize.nix
index 11892ef75e65..e23c5c046bf3 100644
--- a/nixos/modules/services/web-apps/documize.nix
+++ b/nixos/modules/services/web-apps/documize.nix
@@ -9,11 +9,11 @@ let
   cfg = config.services.documize;
 
   mkParams =
-    lib.optional:
+    optional:
     lib.concatMapStrings (
       name:
       let
-        predicate = lib.optional -> cfg.${name} != null;
+        predicate = optional -> cfg.${name} != null;
         template = " -${name} '${toString cfg.${name}}'";
       in
       lib.optionalString predicate template
diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 0e9a5ef3ea54..d4e4da2aaccb 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -5,23 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    any
-    boolToString
-    concatStringsSep
-    isBool
-    isString
-    mapAttrsToList
-    mkDefault
-    mkEnableOption
-    mkIf
-    mkMerge
-    lib.mkOption
-    lib.optionalAttrs
-    types
-    mkPackageOption
-    ;
-
   package = cfg.package.override { inherit (cfg) stateDir; };
 
   cfg = config.services.dolibarr;
@@ -39,12 +22,12 @@ let
 
       toStr =
         k: v:
-        if (any (str: k == str) secretKeys) then
+        if (lib.any (str: k == str) secretKeys) then
           v
-        else if isString v then
+        else if lib.isString v then
           "'${v}'"
-        else if isBool v then
-          boolToString v
+        else if lib.isBool v then
+          lib.boolToString v
         else if v == null then
           "null"
         else
@@ -52,7 +35,7 @@ let
     in
     pkgs.writeText filename ''
       <?php
-      ${lib.concatStringsSep "\n" (mapAttrsToList (k: v: "\$${k} = ${toStr k v};") settings)}
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "\$${k} = ${toStr k v};") settings)}
     '';
 
   # see https://github.com/Dolibarr/dolibarr/blob/develop/htdocs/install/install.forced.sample.php for all possible values
@@ -176,7 +159,7 @@ in
 
     nginx = lib.mkOption {
       type = lib.types.nullOr (
-        types.submodule (
+        lib.types.submodule (
           lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
             # enable encryption by default,
             # as sensitive login and Dolibarr (ERP) data should not be transmitted in clear text.
@@ -229,7 +212,7 @@ in
   };
 
   # implementation
-  config = lib.mkIf cfg.enable (mkMerge [
+  config = lib.mkIf cfg.enable (lib.mkMerge [
     {
 
       assertions = [
diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index 708e1d65f58d..ac8f19d1ff96 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -7,16 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    mkDefault
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    mkRenamedOptionModule
-    types
-    ;
-
   cfg = config.services.engelsystem;
 in
 {
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 41328b98fae0..234f4389252e 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -7,21 +7,6 @@
 let
   cfg = config.services.gancio;
   settingsFormat = pkgs.formats.json { };
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    types
-    literalExpression
-    mkIf
-    lib.optional
-    mapAttrsToList
-    concatStringsSep
-    concatMapStringsSep
-    getExe
-    mkMerge
-    mkDefault
-    ;
 in
 {
   options.services.gancio = {
@@ -44,7 +29,7 @@ in
       default = "gancio";
     };
 
-    settings = lib.mkOption rec {
+    settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
         options = {
@@ -216,17 +201,17 @@ in
 
           rm -f user_locale/*
           ${lib.concatStringsSep "\n" (
-            mapAttrsToList (
+            lib.mapAttrsToList (
               l: c: "ln -sf ${settingsFormat.generate "gancio-${l}-locale.json" c} user_locale/${l}.json"
             ) cfg.userLocale
           )}
 
           rm -f plugins/*
-          ${concatMapStringsSep "\n" (p: "ln -sf ${p} plugins/") cfg.plugins}
+          ${lib.concatMapStringsSep "\n" (p: "ln -sf ${p} plugins/") cfg.plugins}
         '';
 
         serviceConfig = {
-          ExecStart = "${getExe cfg.package} start ${configFile}";
+          ExecStart = "${lib.getExe cfg.package} start ${configFile}";
           # set umask so that nginx can write to the server socket
           # FIXME: upstream socket permission configuration in Nuxt
           UMask = "0002";
diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 026baa147ec1..b82e4e98def7 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -7,15 +7,6 @@
 let
   cfg = config.services.glance;
 
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    mkIf
-    getExe
-    types
-    ;
-
   settingsFormat = pkgs.formats.yaml { };
 in
 {
@@ -108,7 +99,7 @@ in
           let
             glance-yaml = settingsFormat.generate "glance.yaml" cfg.settings;
           in
-          "${getExe cfg.package} --config ${glance-yaml}";
+          "${lib.getExe cfg.package} --config ${glance-yaml}";
         WorkingDirectory = "/var/lib/glance";
         StateDirectory = "glance";
         RuntimeDirectory = "glance";
diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 0b4a48736b38..9a13bf9da8b5 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -6,8 +6,6 @@
 }:
 
 let
-  inherit (lib) lib.mkOption types literalExpression;
-
   cfg = config.services.hedgedoc;
 
   # 21.03 will not be an official release - it was instead 21.05.  This
diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
index 1aa520532286..6a757c78d6e8 100644
--- a/nixos/modules/services/web-apps/immich-public-proxy.nix
+++ b/nixos/modules/services/web-apps/immich-public-proxy.nix
@@ -7,12 +7,6 @@
 let
   cfg = config.services.immich-public-proxy;
   format = pkgs.formats.json { };
-  inherit (lib)
-    types
-    mkIf
-    lib.mkOption
-    mkEnableOption
-    ;
 in
 {
   options.services.immich-public-proxy = {
diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 6411e2932859..ed5459c18575 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -39,12 +39,6 @@ let
     RestrictSUIDSGID = true;
     UMask = "0077";
   };
-  inherit (lib)
-    types
-    mkIf
-    lib.mkOption
-    mkEnableOption
-    ;
 in
 {
   options.services.immich = {
@@ -57,7 +51,7 @@ in
       description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
     };
     environment = lib.mkOption {
-      type = lib.types.submodule { freeformType = types.attrsOf types.str; };
+      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };
       default = { };
       example = {
         IMMICH_LOG_LEVEL = "verbose";
@@ -68,7 +62,7 @@ in
     };
     secretsFile = lib.mkOption {
       type = lib.types.nullOr (
-        types.str
+        lib.types.str
         // {
           # We don't want users to be able to pass a path literal here but
           # it should look like a path.
@@ -122,7 +116,7 @@ in
         Setting it to `null` allows configuring Immich in the web interface.
       '';
       type = lib.types.nullOr (
-        types.submodule {
+        lib.types.submodule {
           freeformType = format.type;
           options = {
             newVersionCheck.enabled = lib.mkOption {
@@ -145,12 +139,12 @@ in
 
     machine-learning = {
       enable =
-        mkEnableOption "immich's machine-learning functionality to detect faces and search for objects"
+        lib.mkEnableOption "immich's machine-learning functionality to detect faces and search for objects"
         // {
           default = true;
         };
       environment = lib.mkOption {
-        type = lib.types.submodule { freeformType = types.attrsOf types.str; };
+        type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };
         default = { };
         example = {
           MACHINE_LEARNING_MODEL_TTL = "600";
@@ -163,11 +157,11 @@ in
 
     database = {
       enable =
-        mkEnableOption "the postgresql database for use with immich. See {option}`services.postgresql`"
+        lib.mkEnableOption "the postgresql database for use with immich. See {option}`services.postgresql`"
         // {
           default = true;
         };
-      createDB = mkEnableOption "the automatic creation of the database for immich." // {
+      createDB = lib.mkEnableOption "the automatic creation of the database for immich." // {
         default = true;
       };
       name = lib.mkOption {
diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
index b037c7402e36..c3b7c180e3b7 100644
--- a/nixos/modules/services/web-apps/isso.nix
+++ b/nixos/modules/services/web-apps/isso.nix
@@ -6,14 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    types
-    literalExpression
-    ;
-
   cfg = config.services.isso;
 
   settingsFormat = pkgs.formats.ini { };
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 97ae013e8df3..3f5c09c6966c 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -10,30 +10,6 @@ let
   cfg = config.services.keycloak;
   opt = options.services.keycloak;
 
-  inherit (lib)
-    types
-    mkMerge
-    lib.mkOption
-    mkChangedOptionModule
-    mkRenamedOptionModule
-    mkRemovedOptionModule
-    mkPackageOption
-    concatStringsSep
-    mapAttrsToList
-    escapeShellArg
-    mkIf
-    lib.optionalString
-    lib.optionals
-    mkDefault
-    literalExpression
-    isAttrs
-    literalMD
-    maintainers
-    catAttrs
-    collect
-    hasPrefix
-    ;
-
   inherit (builtins)
     elem
     typeOf
@@ -55,12 +31,12 @@ in
       [ "services" "keycloak" "forceBackendUrlToFrontendUrl" ]
       [ "services" "keycloak" "settings" "hostname-strict-backchannel" ]
     )
-    (mkChangedOptionModule
+    (lib.mkChangedOptionModule
       [ "services" "keycloak" "httpPort" ]
       [ "services" "keycloak" "settings" "http-port" ]
       (config: builtins.fromJSON config.services.keycloak.httpPort)
     )
-    (mkChangedOptionModule
+    (lib.mkChangedOptionModule
       [ "services" "keycloak" "httpsPort" ]
       [ "services" "keycloak" "settings" "https-port" ]
       (config: builtins.fromJSON config.services.keycloak.httpsPort)
@@ -79,7 +55,7 @@ in
 
   options.services.keycloak =
     let
-      inherit (types)
+      inherit (lib.types)
         bool
         str
         int
@@ -180,7 +156,7 @@ in
           lib.mkOption {
             type = port;
             default = dbPorts.${cfg.database.type};
-            defaultText = literalMD "default port of selected database";
+            defaultText = lib.literalMD "default port of selected database";
             description = ''
               Port of the database to connect to.
             '';
@@ -331,7 +307,7 @@ in
               type = str;
               default = "/";
               example = "/auth";
-              apply = x: if !(hasPrefix "/") x then "/" + x else x;
+              apply = x: if !(lib.hasPrefix "/") x then "/" + x else x;
               description = ''
                 The path relative to `/` for serving
                 resources.
@@ -448,7 +424,7 @@ in
         done
 
         ${lib.concatStringsSep "\n" (
-          mapAttrsToList (name: theme: "linkTheme ${theme} ${lib.escapeShellArg name}") cfg.themes
+          lib.mapAttrsToList (name: theme: "linkTheme ${theme} ${lib.escapeShellArg name}") cfg.themes
         )}
       '';
 
@@ -471,7 +447,7 @@ in
         };
       };
 
-      isSecret = v: isAttrs v && v ? _secret && isString v._secret;
+      isSecret = v: lib.isAttrs v && v ? _secret && isString v._secret;
       filteredConfig = lib.converge (lib.filterAttrsRecursive (
         _: v:
         !elem v [
@@ -539,7 +515,7 @@ in
 
       services.keycloak.settings =
         let
-          postgresParams = concatStringsSep "&" (
+          postgresParams = lib.concatStringsSep "&" (
             lib.optionals cfg.database.useSSL [
               "ssl=true"
             ]
@@ -548,7 +524,7 @@ in
               "sslmode=verify-ca"
             ]
           );
-          mariadbParams = concatStringsSep "&" (
+          mariadbParams = lib.concatStringsSep "&" (
             [
               "characterEncoding=UTF-8"
             ]
@@ -564,7 +540,7 @@ in
           );
           dbProps = if cfg.database.type == "postgresql" then postgresParams else mariadbParams;
         in
-        mkMerge [
+        lib.mkMerge [
           {
             db = if cfg.database.type == "postgresql" then "postgres" else cfg.database.type;
             db-username = if databaseActuallyCreateLocally then "keycloak" else cfg.database.username;
@@ -659,7 +635,7 @@ in
               ]
             else
               [ ];
-          secretPaths = catAttrs "_secret" (collect isSecret cfg.settings);
+          secretPaths = lib.catAttrs "_secret" (lib.collect isSecret cfg.settings);
           mkSecretReplacement = file: ''
             replace-secret ${hashString "sha256" file} $CREDENTIALS_DIRECTORY/${baseNameOf file} /run/keycloak/conf/keycloak.conf
           '';
@@ -735,7 +711,7 @@ in
         let
           dbPkg = if cfg.database.type == "mariadb" then pkgs.mariadb else pkgs.mysql80;
         in
-        mkIf createLocalMySQL (mkDefault dbPkg);
+        lib.mkIf createLocalMySQL (lib.mkDefault dbPkg);
     };
 
   meta.doc = ./keycloak.md;
diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
index 2e72083cd722..6185d320cec9 100644
--- a/nixos/modules/services/web-apps/komga.nix
+++ b/nixos/modules/services/web-apps/komga.nix
@@ -7,8 +7,6 @@
 
 let
   cfg = config.services.komga;
-  inherit (lib) lib.mkOption mkEnableOption maintainers;
-  inherit (lib.types) port str bool;
 
   settingsFormat = pkgs.formats.yaml { };
 in
@@ -35,19 +33,19 @@ in
       enable = lib.mkEnableOption "Komga, a free and open source comics/mangas media server";
 
       user = lib.mkOption {
-        type = str;
+        type = lib.types.str;
         default = "komga";
         description = "User account under which Komga runs.";
       };
 
       group = lib.mkOption {
-        type = str;
+        type = lib.types.str;
         default = "komga";
         description = "Group under which Komga runs.";
       };
 
       stateDir = lib.mkOption {
-        type = str;
+        type = lib.types.str;
         default = "/var/lib/komga";
         description = "State and configuration directory Komga will use.";
       };
@@ -68,7 +66,7 @@ in
       };
 
       openFirewall = lib.mkOption {
-        type = bool;
+        type = lib.types.bool;
         default = false;
         description = "Whether to open the firewall for the port in {option}`services.komga.settings.server.port`.";
       };
@@ -76,9 +74,6 @@ in
   };
 
   config =
-    let
-      inherit (lib) mkIf getExe;
-    in
     lib.mkIf cfg.enable {
       assertions = [
         {
@@ -130,7 +125,7 @@ in
 
           Type = "simple";
           Restart = "on-failure";
-          ExecStart = getExe pkgs.komga;
+          ExecStart = lib.getExe pkgs.komga;
 
           StateDirectory = lib.mkIf (cfg.stateDir == "/var/lib/komga") "komga";
 
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 00e8fbbca9de..666dcb92a1a0 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -6,24 +6,6 @@
 }:
 
 let
-
-  inherit (lib)
-    mkDefault
-    mkEnableOption
-    mkForce
-    mkIf
-    mkMerge
-    lib.mkOption
-    mkPackageOption
-    ;
-  inherit (lib)
-    literalExpression
-    mapAttrs
-    lib.optional
-    lib.optionalString
-    types
-    ;
-
   cfg = config.services.limesurvey;
   fpm = config.services.phpfpm.pools.limesurvey;
 
@@ -280,7 +262,7 @@ in
       }
     ];
 
-    services.limesurvey.config = mapAttrs (name: mkDefault) {
+    services.limesurvey.config = lib.mapAttrs (name: lib.mkDefault) {
       runtimePath = "${stateDir}/tmp/runtime";
       components = {
         db = {
@@ -368,7 +350,7 @@ in
       virtualHosts.${cfg.virtualHost.hostName} = lib.mkMerge [
         cfg.virtualHost
         {
-          documentRoot = mkForce "${cfg.package}/share/limesurvey";
+          documentRoot = lib.mkForce "${cfg.package}/share/limesurvey";
           extraConfig = ''
             Alias "/tmp" "${stateDir}/tmp"
             <Directory "${stateDir}">
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index c8133ed362ec..cf889e773abd 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -1,10 +1,6 @@
 { config, pkgs, lib, ... }:
 
 let
-
-  inherit (lib) mkDefault mkEnableOption mkPackageOption mkForce mkIf mkMerge lib.mkOption;
-  inherit (lib) concatStringsSep literalExpression mapAttrsToList lib.optional lib.optionals lib.optionalString types;
-
   cfg = config.services.mediawiki;
   fpm = config.services.phpfpm.pools.mediawiki;
   user = "mediawiki";
@@ -31,12 +27,12 @@ let
       cp -r * $out/
 
       # try removing directories before symlinking to allow overwriting any builtin extension or skin
-      ${lib.concatStringsSep "\n" (mapAttrsToList (k: v: ''
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: ''
         rm -rf $out/share/mediawiki/skins/${k}
         ln -s ${v} $out/share/mediawiki/skins/${k}
       '') cfg.skins)}
 
-      ${lib.concatStringsSep "\n" (mapAttrsToList (k: v: ''
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: ''
         rm -rf $out/share/mediawiki/extensions/${k}
         ln -s ${if v != null then v else "$src/share/mediawiki/extensions/${k}"} $out/share/mediawiki/extensions/${k}
       '') cfg.extensions)}
@@ -197,10 +193,10 @@ let
         $wgDiff3 = "${pkgs.diffutils}/bin/diff3";
 
         # Enabled skins.
-        ${lib.concatStringsSep "\n" (mapAttrsToList (k: v: "wfLoadSkin('${k}');") cfg.skins)}
+        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "wfLoadSkin('${k}');") cfg.skins)}
 
         # Enabled extensions.
-        ${lib.concatStringsSep "\n" (mapAttrsToList (k: v: "wfLoadExtension('${k}');") cfg.extensions)}
+        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "wfLoadExtension('${k}');") cfg.extensions)}
 
 
         # End of automatically generated settings.
@@ -294,7 +290,7 @@ in
 
       skins = lib.mkOption {
         default = {};
-        type = lib.types.attrsOf types.path;
+        type = lib.types.attrsOf lib.types.path;
         description = ''
           Attribute set of paths whose content is copied to the {file}`skins`
           subdirectory of the MediaWiki installation in addition to the default skins.
@@ -303,7 +299,7 @@ in
 
       extensions = lib.mkOption {
         default = {};
-        type = lib.types.attrsOf (types.nullOr types.path);
+        type = lib.types.attrsOf (lib.types.nullOr lib.types.path);
         description = ''
           Attribute set of paths whose content is copied to the {file}`extensions`
           subdirectory of the MediaWiki installation and enabled in configuration.
@@ -531,7 +527,7 @@ in
       virtualHosts.${cfg.httpd.virtualHost.hostName} = lib.mkMerge [
         cfg.httpd.virtualHost
         {
-          documentRoot = mkForce "${pkg}/share/mediawiki";
+          documentRoot = lib.mkForce "${pkg}/share/mediawiki";
           extraConfig = ''
             <Directory "${pkg}/share/mediawiki">
               <FilesMatch "\.php$">
diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index a0a2d538bff2..6ccae3eb6471 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -6,15 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    mkIf
-    lib.mkOption
-    types
-    literalExpression
-    ;
-
   cfg = config.services.meme-bingo-web;
 in
 {
diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 929d438e2d42..c16b00c8d93c 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -6,15 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    types
-    literalExpression
-    mkIf
-    mkDefault
-    ;
   cfg = config.services.miniflux;
 
   defaultAddress = "localhost:8080";
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 198e8be2c734..a7c0c3bf9708 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -6,24 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkDefault
-    mkEnableOption
-    mkPackageOption
-    mkForce
-    mkIf
-    mkMerge
-    lib.mkOption
-    types
-    ;
-  inherit (lib)
-    concatStringsSep
-    literalExpression
-    mapAttrsToList
-    lib.optional
-    lib.optionalString
-    ;
-
   cfg = config.services.moodle;
   fpm = config.services.phpfpm.pools.moodle;
 
@@ -327,7 +309,7 @@ in
       virtualHosts.${cfg.virtualHost.hostName} = lib.mkMerge [
         cfg.virtualHost
         {
-          documentRoot = mkForce "${cfg.package}/share/moodle";
+          documentRoot = lib.mkForce "${cfg.package}/share/moodle";
           extraConfig = ''
             <Directory "${cfg.package}/share/moodle">
               <FilesMatch "\.php$">
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 4937ed0fe6a4..31a13fbbc59b 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -1,20 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib)
-    filterAttrsRecursive
-    generators
-    literalExpression
-    mkDefault
-    mkIf
-    lib.mkOption
-    mkEnableOption
-    mkPackageOption
-    mkMerge
-    pipe
-    types
-    ;
-
   cfg = config.services.movim;
 
   defaultPHPCfg = {
@@ -28,13 +14,13 @@ let
     "opcache.fast_shutdown" = 1;
   };
 
-  phpCfg = generators.toKeyValue
-    { mkKeyValue = generators.mkKeyValueDefault { } " = "; }
+  phpCfg = lib.generators.toKeyValue
+    { mkKeyValue = lib.generators.mkKeyValueDefault { } " = "; }
     (defaultPHPCfg // cfg.phpCfg);
 
   podConfigFlags =
     let
-      bevalue = a: lib.escapeShellArg (generators.mkValueStringDefault { } a);
+      bevalue = a: lib.escapeShellArg (lib.generators.mkValueStringDefault { } a);
     in
     lib.concatStringsSep " "
       (lib.attrsets.foldlAttrs
@@ -131,9 +117,9 @@ let
         ];
       });
 
-  configFile = pipe cfg.settings [
+  configFile = lib.pipe cfg.settings [
     (lib.filterAttrsRecursive (_: v: v != null))
-    (generators.toKeyValue { })
+    (lib.generators.toKeyValue { })
     (pkgs.writeText "movim-env")
   ];
 
@@ -151,11 +137,11 @@ in
     movim = {
       enable = lib.mkEnableOption "a Movim instance";
       package = lib.mkPackageOption pkgs "movim" { };
-      phpPackage = mkPackageOption pkgs "php" { };
+      phpPackage = lib.mkPackageOption pkgs "php" { };
 
       phpCfg = lib.mkOption {
         type = with lib.types; attrsOf (oneOf [ int str bool ]);
-        defaultText = lib.literalExpression (generators.toPretty { } defaultPHPCfg);
+        defaultText = lib.literalExpression (lib.generators.toPretty { } defaultPHPCfg);
         default = { };
         description = "Extra PHP INI options such as `memory_limit`, `max_execution_time`, etc.";
       };
diff --git a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
index 6789a8070fbb..cfd3afb72e58 100644
--- a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
+++ b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
@@ -7,13 +7,6 @@
 
 let
 
-  inherit (lib)
-    mkIf
-    mkEnableOption
-    lib.mkOption
-    types
-    literalExpression
-    ;
   cfg = config.services.nextcloud-whiteboard-server;
 
 in
diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
index f8f1ab864b89..3c0fea2671c3 100644
--- a/nixos/modules/services/web-apps/open-web-calendar.nix
+++ b/nixos/modules/services/web-apps/open-web-calendar.nix
@@ -6,16 +6,6 @@
 }:
 
 let
-  inherit (lib)
-    mkIf
-    lib.mkOption
-    mkEnableOption
-    mkPackageOption
-    mkDefault
-    types
-    concatMapStringsSep
-    generators
-    ;
   cfg = config.services.open-web-calendar;
 
   nixosSpec = calendarSettingsFormat.generate "nixos_specification.json" cfg.calendarSettings;
diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
index f88e28fa90fc..bcd07227e1cb 100644
--- a/nixos/modules/services/web-apps/pict-rs.nix
+++ b/nixos/modules/services/web-apps/pict-rs.nix
@@ -7,7 +7,6 @@
 
 let
   cfg = config.services.pict-rs;
-  inherit (lib) maintainers lib.mkOption types;
 in
 {
   meta.maintainers = with lib.maintainers; [ happysalada ];
@@ -27,7 +26,7 @@ in
     };
 
     repoPath = lib.mkOption {
-      type = lib.types.nullOr (types.path);
+      type = lib.types.nullOr (lib.types.path);
       default = null;
       description = ''
         The directory where to store the database.
@@ -36,7 +35,7 @@ in
     };
 
     storePath = lib.mkOption {
-      type = lib.types.nullOr (types.path);
+      type = lib.types.nullOr (lib.types.path);
       default = null;
       description = ''
         The directory where to store the uploaded images.
diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
index af86a9b89bb1..3290c5e1af34 100644
--- a/nixos/modules/services/web-apps/pingvin-share.nix
+++ b/nixos/modules/services/web-apps/pingvin-share.nix
@@ -7,13 +7,6 @@
 
 let
   cfg = config.services.pingvin-share;
-  inherit (lib)
-    lib.mkOption
-    mkEnableOption
-    mkIf
-    mkPackageOption
-    types
-    ;
 in
 
 {
diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 28b78ad8f70d..e56455fc27ee 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -1,16 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib)
-    literalExpression
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    mkRemovedOptionModule
-    types
-    ;
-
   cfg = config.services.plantuml-server;
 
 in
@@ -27,8 +17,8 @@ in
       package = lib.mkPackageOption pkgs "plantuml-server" { };
 
       packages = {
-        jdk = mkPackageOption pkgs "jdk" { };
-        jetty = mkPackageOption pkgs "jetty" {
+        jdk = lib.mkPackageOption pkgs "jdk" { };
+        jetty = lib.mkPackageOption pkgs "jetty" {
           default = [ "jetty_11" ];
           extraDescription = ''
             At the time of writing (v1.2023.12), PlantUML Server does not support
@@ -77,7 +67,7 @@ in
         description = "Limits image width and height.";
       };
 
-      graphvizPackage = mkPackageOption pkgs "graphviz" { };
+      graphvizPackage = lib.mkPackageOption pkgs "graphviz" { };
 
       plantumlStats = lib.mkOption {
         type = lib.types.bool;
diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
index 68bbd845a622..e8694a5ed730 100644
--- a/nixos/modules/services/web-apps/porn-vault/default.nix
+++ b/nixos/modules/services/web-apps/porn-vault/default.nix
@@ -9,15 +9,6 @@ let
   cfg = config.services.porn-vault;
   configFormat = pkgs.formats.json { };
   defaultConfig = import ./default-config.nix;
-  inherit (lib)
-    mkIf
-    mkEnableOption
-    mkPackageOption
-    lib.mkOption
-    getExe
-    literalExpression
-    types
-    ;
 in
 {
   options = {
@@ -75,7 +66,7 @@ in
         PORT = toString cfg.port;
       };
       serviceConfig = {
-        ExecStart = getExe cfg.package;
+        ExecStart = lib.getExe cfg.package;
         CacheDirectory = "porn-vault";
         # Hardening options
         CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 40ae732fb6ff..bf82b5b2ef21 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -7,34 +7,12 @@
 }:
 
 let
-  inherit (lib)
-    concatMapStringsSep
-    escapeShellArgs
-    filter
-    filterAttrs
-    getExe
-    getExe'
-    isAttrs
-    isList
-    literalExpression
-    mapAttrs
-    mkDefault
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    lib.optionals
-    lib.optionalString
-    recursiveUpdate
-    types
-    ;
-
   filterRecursiveNull =
     o:
-    if isAttrs o then
-      mapAttrs (_: v: filterRecursiveNull v) (lib.filterAttrs (_: v: v != null) o)
-    else if isList o then
-      map filterRecursiveNull (filter (v: v != null) o)
+    if lib.isAttrs o then
+      lib.mapAttrs (_: v: filterRecursiveNull v) (lib.filterAttrs (_: v: v != null) o)
+    else if lib.isList o then
+      map filterRecursiveNull (lib.filter (v: v != null) o)
     else
       o;
 
@@ -128,7 +106,7 @@ in
         Extra arguments to pass to gunicorn.
         See <https://docs.pretix.eu/en/latest/admin/installation/manual_smallscale.html#start-pretix-as-a-service> for details.
       '';
-      apply = escapeShellArgs;
+      apply = lib.escapeShellArgs;
     };
 
     celery = {
@@ -371,7 +349,7 @@ in
           tools = {
             pdftk = lib.mkOption {
               type = lib.types.path;
-              default = getExe pkgs.pdftk;
+              default = lib.getExe pkgs.pdftk;
               defaultText = lib.literalExpression ''
                 lib.getExe pkgs.pdftk
               '';
@@ -403,7 +381,7 @@ in
           sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} ${lib.optionalString withRedis "-g redis-pretix"} --preserve-env=PRETIX_CONFIG_FILE'
         fi
         export PRETIX_CONFIG_FILE=${configFile}
-        $sudo ${getExe' pythonEnv "pretix-manage"} "$@"
+        $sudo ${lib.getExe' pythonEnv "pretix-manage"} "$@"
       '')
     ];
 
@@ -528,7 +506,7 @@ in
         };
       in
       {
-        pretix-web = recursiveUpdate commonUnitConfig {
+        pretix-web = lib.recursiveUpdate commonUnitConfig {
           description = "pretix web service";
           after = [
             "network.target"
@@ -542,10 +520,10 @@ in
 
             pluginsFile="${cfg.settings.pretix.datadir}/.plugins"
             plugins=$(cat "$pluginsFile" 2>/dev/null || echo "")
-            configuredPlugins="${concatMapStringsSep "|" (package: package.name) cfg.plugins}"
+            configuredPlugins="${lib.concatMapStringsSep "|" (package: package.name) cfg.plugins}"
 
             if [[ $version != ${cfg.package.version} || $plugins != $configuredPlugins ]]; then
-              ${getExe' pythonEnv "pretix-manage"} migrate
+              ${lib.getExe' pythonEnv "pretix-manage"} migrate
 
               echo "${cfg.package.version}" > "$versionFile"
               echo "$configuredPlugins" > "$pluginsFile"
@@ -553,23 +531,23 @@ in
           '';
           serviceConfig = {
             TimeoutStartSec = "15min";
-            ExecStart = "${getExe' pythonEnv "gunicorn"} --bind unix:/run/pretix/pretix.sock ${cfg.gunicorn.extraArgs} pretix.wsgi";
+            ExecStart = "${lib.getExe' pythonEnv "gunicorn"} --bind unix:/run/pretix/pretix.sock ${cfg.gunicorn.extraArgs} pretix.wsgi";
             RuntimeDirectory = "pretix";
             Restart = "on-failure";
           };
         };
 
-        pretix-periodic = recursiveUpdate commonUnitConfig {
+        pretix-periodic = lib.recursiveUpdate commonUnitConfig {
           description = "pretix periodic task runner";
           # every 15 minutes
           startAt = [ "*:3,18,33,48" ];
           serviceConfig = {
             Type = "oneshot";
-            ExecStart = "${getExe' pythonEnv "pretix-manage"} runperiodic";
+            ExecStart = "${lib.getExe' pythonEnv "pretix-manage"} runperiodic";
           };
         };
 
-        pretix-worker = recursiveUpdate commonUnitConfig {
+        pretix-worker = lib.recursiveUpdate commonUnitConfig {
           description = "pretix asynchronous job runner";
           after = [
             "network.target"
@@ -578,7 +556,7 @@ in
           ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
-            ExecStart = "${getExe' pythonEnv "celery"} -A pretix.celery_app worker ${cfg.celery.extraArgs}";
+            ExecStart = "${lib.getExe' pythonEnv "celery"} -A pretix.celery_app worker ${cfg.celery.extraArgs}";
             Restart = "on-failure";
           };
         };
diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
index 9893dc0ea54c..cbaedc16ac62 100644
--- a/nixos/modules/services/web-apps/rimgo.nix
+++ b/nixos/modules/services/web-apps/rimgo.nix
@@ -6,18 +6,6 @@
 }:
 let
   cfg = config.services.rimgo;
-  inherit (lib)
-    lib.mkOption
-    mkEnableOption
-    mkPackageOption
-    mkDefault
-    mkIf
-    types
-    literalExpression
-    lib.optionalString
-    getExe
-    mapAttrs
-    ;
 in
 {
   options.services.rimgo = {
@@ -58,9 +46,9 @@ in
       description = "Rimgo";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      environment = mapAttrs (_: toString) cfg.settings;
+      environment = lib.mapAttrs (_: toString) cfg.settings;
       serviceConfig = {
-        ExecStart = getExe cfg.package;
+        ExecStart = lib.getExe cfg.package;
         AmbientCapabilities = lib.mkIf (cfg.settings.PORT < 1024) [
           "CAP_NET_BIND_SERVICE"
         ];
@@ -68,7 +56,7 @@ in
         Restart = "on-failure";
         RestartSec = "5s";
         CapabilityBoundingSet = [
-          (optionalString (cfg.settings.PORT < 1024) "CAP_NET_BIND_SERVICE")
+          (lib.optionalString (cfg.settings.PORT < 1024) "CAP_NET_BIND_SERVICE")
         ];
         DeviceAllow = [ "" ];
         LockPersonality = true;
diff --git a/nixos/modules/services/web-apps/screego.nix b/nixos/modules/services/web-apps/screego.nix
index 34817e67d130..fb194bed7150 100644
--- a/nixos/modules/services/web-apps/screego.nix
+++ b/nixos/modules/services/web-apps/screego.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-  inherit (lib) lib.mkOption types mkIf;
   cfg = config.services.screego;
   defaultSettings = {
     SCREEGO_SERVER_ADDRESS = "127.0.0.1:5050";
@@ -67,7 +66,7 @@ in
       turnUDPPorts = lib.splitString ":" mergedConfig.SCREEGO_TURN_PORT_RANGE;
       turnPort = lib.toInt (builtins.elemAt (lib.splitString ":" mergedConfig.SCREEGO_TURN_ADDRESS) 1);
     in
-    mkIf (cfg.enable) {
+    lib.mkIf (cfg.enable) {
 
       networking.firewall = lib.mkIf cfg.openFirewall {
         allowedTCPPorts = [ turnPort ];
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index a3a0bf55355b..5753c4520c6a 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -7,13 +7,6 @@
 
 let
   cfg = config.services.suwayomi-server;
-  inherit (lib)
-    lib.mkOption
-    mkEnableOption
-    mkIf
-    types
-    ;
-
   format = pkgs.formats.hocon { };
 in
 {
@@ -81,7 +74,7 @@ in
                 '';
               };
 
-              basicAuthEnabled = mkEnableOption ''
+              basicAuthEnabled = lib.mkEnableOption ''
                 basic access authentication for Suwayomi-Server.
                 Enabling this option is useful when hosting on a public network/the Internet
               '';
diff --git a/nixos/modules/services/web-apps/wakapi.nix b/nixos/modules/services/web-apps/wakapi.nix
index cae9d232f281..76a0da40ff09 100644
--- a/nixos/modules/services/web-apps/wakapi.nix
+++ b/nixos/modules/services/web-apps/wakapi.nix
@@ -9,18 +9,6 @@ let
 
   settingsFormat = pkgs.formats.yaml { };
   settingsFile = settingsFormat.generate "wakapi-settings" cfg.settings;
-
-  inherit (lib)
-    getExe
-    lib.mkOption
-    mkEnableOption
-    mkPackageOption
-    types
-    mkIf
-    lib.optional
-    mkMerge
-    singleton
-    ;
 in
 {
   options.services.wakapi = {
@@ -68,7 +56,7 @@ in
     };
 
     database = {
-      createLocally = mkEnableOption ''
+      createLocally = lib.mkEnableOption ''
         automatic database configuration.
 
         ::: {.note}
@@ -78,7 +66,7 @@ in
 
       dialect = lib.mkOption {
         type = lib.types.nullOr (
-          types.enum [
+          lib.types.enum [
             "postgres"
             "sqlite3"
             "mysql"
@@ -134,7 +122,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       script = ''
-        exec ${getExe cfg.package} -config ${settingsFile}
+        exec ${lib.getExe cfg.package} -config ${settingsFile}
       '';
 
       serviceConfig = {
@@ -216,7 +204,7 @@ in
     services.postgresql = lib.mkIf (cfg.database.createLocally && cfg.database.dialect == "postgres") {
       enable = true;
 
-      ensureDatabases = singleton cfg.database.name;
+      ensureDatabases = lib.singleton cfg.database.name;
       ensureUsers = lib.singleton {
         name = cfg.settings.db.user;
         ensureDBOwnership = true;
diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index f21daac04b75..c3cb9669290f 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -1,10 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (builtins) toString;
-  inherit (lib) types mkIf lib.mkOption mkDefault;
-  inherit (lib) lib.optional lib.optionals lib.optionalAttrs lib.optionalString;
-
   inherit (pkgs) sqlite;
 
   format = pkgs.formats.ini {
diff --git a/nixos/modules/services/web-apps/your_spotify.nix b/nixos/modules/services/web-apps/your_spotify.nix
index c8ffa2e2d663..61a20f37851c 100644
--- a/nixos/modules/services/web-apps/your_spotify.nix
+++ b/nixos/modules/services/web-apps/your_spotify.nix
@@ -5,50 +5,27 @@
   ...
 }:
 let
-  inherit (lib)
-    boolToString
-    concatMapAttrs
-    concatStrings
-    isBool
-    mapAttrsToList
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkPackageOption
-    lib.optionalAttrs
-    types
-    mkDefault
-    ;
   cfg = config.services.your_spotify;
 
-  configEnv = concatMapAttrs (
+  configEnv = lib.concatMapAttrs (
     name: value:
     lib.optionalAttrs (value != null) {
-      ${name} = if isBool value then boolToString value else toString value;
+      ${name} = if lib.isBool value then lib.boolToString value else toString value;
     }
   ) cfg.settings;
 
   configFile = pkgs.writeText "your_spotify.env" (
-    concatStrings (mapAttrsToList (name: value: "${name}=${value}\n") configEnv)
+    lib.concatStrings (lib.mapAttrsToList (name: value: "${name}=${value}\n") configEnv)
   );
 in
 {
   options.services.your_spotify =
-    let
-      inherit (types)
-        nullOr
-        port
-        str
-        path
-        package
-        ;
-    in
     {
       enable = lib.mkEnableOption "your_spotify";
 
-      enableLocalDB = mkEnableOption "a local mongodb instance";
+      enableLocalDB = lib.mkEnableOption "a local mongodb instance";
       nginxVirtualHost = lib.mkOption {
-        type = nullOr str;
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           If set creates an nginx virtual host for the client.
@@ -60,12 +37,12 @@ in
       package = lib.mkPackageOption pkgs "your_spotify" { };
 
       clientPackage = lib.mkOption {
-        type = package;
+        type = lib.types.package;
         description = "Client package to use.";
       };
 
       spotifySecretFile = lib.mkOption {
-        type = path;
+        type = lib.types.path;
         description = ''
           A file containing the secret key of your Spotify application.
           Refer to: [Creating the Spotify Application](https://github.com/Yooooomi/your_spotify#creating-the-spotify-application).
@@ -84,10 +61,10 @@ in
           }
         '';
         type = lib.types.submodule {
-          freeformType = types.attrsOf types.str;
+          freeformType = lib.types.attrsOf lib.types.str;
           options = {
             CLIENT_ENDPOINT = lib.mkOption {
-              type = str;
+              type = lib.types.str;
               description = ''
                 The endpoint of your web application.
                 Has to include a protocol Prefix (e.g. `http://`)
@@ -95,7 +72,7 @@ in
               example = "https://your_spotify.example.org";
             };
             API_ENDPOINT = lib.mkOption {
-              type = str;
+              type = lib.types.str;
               description = ''
                 The endpoint of your server
                 This api has to be reachable from the device you use the website from not from the server.
@@ -106,19 +83,19 @@ in
               example = "https://localhost:3000";
             };
             SPOTIFY_PUBLIC = lib.mkOption {
-              type = str;
+              type = lib.types.str;
               description = ''
                 The public client ID of your Spotify application.
                 Refer to: [Creating the Spotify Application](https://github.com/Yooooomi/your_spotify#creating-the-spotify-application)
               '';
             };
             MONGO_ENDPOINT = lib.mkOption {
-              type = str;
+              type = lib.types.str;
               description = ''The endpoint of the Mongo database.'';
               default = "mongodb://localhost:27017/your_spotify";
             };
             PORT = lib.mkOption {
-              type = port;
+              type = lib.types.port;
               description = "The port of the api server";
               default = 3000;
             };
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 3e7e45fba36b..3ac776786c21 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -7,26 +7,6 @@
 }:
 
 let
-
-  inherit (lib)
-    mkDefault
-    mkEnableOption
-    mkPackageOption
-    mkRenamedOptionModule
-    mkForce
-    mkIf
-    mkMerge
-    lib.mkOption
-    types
-    ;
-  inherit (lib)
-    literalExpression
-    mapAttrs
-    lib.optionalString
-    lib.optionals
-    versionAtLeast
-    ;
-
   cfg = config.services.zabbixWeb;
   opt = options.services.zabbixWeb;
   fpm = config.services.phpfpm.pools.zabbix;
@@ -261,7 +241,7 @@ in
     services.zabbixWeb.extraConfig =
       lib.optionalString
         (
-          (versionAtLeast config.system.stateVersion "20.09") && (versionAtLeast cfg.package.version "5.0.0")
+          (lib.versionAtLeast config.system.stateVersion "20.09") && (lib.versionAtLeast cfg.package.version "5.0.0")
         )
         ''
           $DB['DOUBLE_IEEE754'] = 'true';
@@ -315,7 +295,7 @@ in
       virtualHosts.${cfg.hostname} = lib.mkMerge [
         cfg.httpd.virtualHost
         {
-          documentRoot = mkForce "${cfg.package}/share/zabbix";
+          documentRoot = lib.mkForce "${cfg.package}/share/zabbix";
           extraConfig = ''
             <Directory "${cfg.package}/share/zabbix">
               <FilesMatch "\.php$">
@@ -337,7 +317,7 @@ in
       virtualHosts.${cfg.hostname} = lib.mkMerge [
         cfg.nginx.virtualHost
         {
-          root = mkForce "${cfg.package}/share/zabbix";
+          root = lib.mkForce "${cfg.package}/share/zabbix";
           locations."/" = {
             index = "index.html index.htm index.php";
             tryFiles = "$uri $uri/ =404";
@@ -350,12 +330,12 @@ in
       ];
     };
 
-    users.users.${user} = mapAttrs (name: mkDefault) {
+    users.users.${user} = lib.mapAttrs (name: lib.mkDefault) {
       description = "Zabbix daemon user";
       uid = config.ids.uids.zabbix;
       inherit group;
     };
 
-    users.groups.${group} = mapAttrs (name: mkDefault) { gid = config.ids.gids.zabbix; };
+    users.groups.${group} = lib.mapAttrs (name: lib.mkDefault) { gid = config.ids.gids.zabbix; };
   };
 }
diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index 0599e789acc2..45dc3cb3ff17 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -12,14 +12,6 @@ let
 in
 {
   options.services.zitadel =
-    let
-      inherit (lib)
-        mkEnableOption
-        lib.mkOption
-        mkPackageOption
-        types
-        ;
-    in
     {
       enable = lib.mkEnableOption "ZITADEL, a user and identity access management platform";
 
diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index c4552e547e3d..a76b90ff52da 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -611,7 +611,7 @@ in
 
     assertions = [
       {
-        assertion = all (hostOpts: !hostOpts.enableSSL) vhosts;
+        assertion = lib.all (hostOpts: !hostOpts.enableSSL) vhosts;
         message = ''
           The option `services.httpd.virtualHosts.<name>.enableSSL` no longer has any effect; please remove it.
           Select one of `services.httpd.virtualHosts.<name>.addSSL`, `services.httpd.virtualHosts.<name>.forceSSL`,
@@ -619,7 +619,7 @@ in
         '';
       }
       {
-        assertion = all (hostOpts: with hostOpts; !(addSSL && onlySSL) && !(forceSSL && onlySSL) && !(addSSL && forceSSL)) vhosts;
+        assertion = lib.all (hostOpts: with hostOpts; !(addSSL && onlySSL) && !(forceSSL && onlySSL) && !(addSSL && forceSSL)) vhosts;
         message = ''
           Options `services.httpd.virtualHosts.<name>.addSSL`,
           `services.httpd.virtualHosts.<name>.onlySSL` and `services.httpd.virtualHosts.<name>.forceSSL`
@@ -627,7 +627,7 @@ in
         '';
       }
       {
-        assertion = all (hostOpts: !(hostOpts.enableACME && hostOpts.useACMEHost != null)) vhosts;
+        assertion = lib.all (hostOpts: !(hostOpts.enableACME && hostOpts.useACMEHost != null)) vhosts;
         message = ''
           Options `services.httpd.virtualHosts.<name>.enableACME` and
           `services.httpd.virtualHosts.<name>.useACMEHost` are mutually exclusive.
@@ -647,7 +647,7 @@ in
     }) vhostCertNames;
 
     warnings =
-      mapAttrsToList (name: hostOpts: ''
+      lib.mapAttrsToList (name: hostOpts: ''
         Using config.services.httpd.virtualHosts."${name}".servedFiles is deprecated and will become unsupported in a future release. Your configuration will continue to work as is but please migrate your configuration to config.services.httpd.virtualHosts."${name}".locations before the 20.09 release of NixOS.
       '') (lib.filterAttrs (name: hostOpts: hostOpts.servedFiles != []) cfg.virtualHosts);
 
@@ -666,21 +666,21 @@ in
     security.acme.certs = let
       acmePairs = map (hostOpts: let
         hasRoot = hostOpts.acmeRoot != null;
-      in nameValuePair hostOpts.hostName {
+      in lib.nameValuePair hostOpts.hostName {
         group = lib.mkDefault cfg.group;
         # if acmeRoot is null inherit config.security.acme
         # Since config.security.acme.certs.<cert>.webroot's own default value
         # should take precedence set priority higher than lib.mkOptionDefault
-        webroot = mkOverride (if hasRoot then 1000 else 2000) hostOpts.acmeRoot;
+        webroot = lib.mkOverride (if hasRoot then 1000 else 2000) hostOpts.acmeRoot;
         # Also nudge dnsProvider to null in case it is inherited
-        dnsProvider = mkOverride (if hasRoot then 1000 else 2000) null;
+        dnsProvider = lib.mkOverride (if hasRoot then 1000 else 2000) null;
         extraDomainNames = hostOpts.serverAliases;
         # Use the vhost-specific email address if provided, otherwise let
         # security.acme.email or security.acme.certs.<cert>.email be used.
-        email = mkOverride 2000 (if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr);
+        email = lib.mkOverride 2000 (if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr);
       # Filter for enableACME-only vhosts. Don't want to create dud certs
-      }) (filter (hostOpts: hostOpts.useACMEHost == null) acmeEnabledVhosts);
-    in listToAttrs acmePairs;
+      }) (lib.filter (hostOpts: hostOpts.useACMEHost == null) acmeEnabledVhosts);
+    in lib.listToAttrs acmePairs;
 
     # httpd requires a stable path to the configuration file for reloads
     environment.etc."httpd/httpd.conf".source = cfg.configFile;
@@ -713,7 +713,7 @@ in
         date.timezone = "${config.time.timeZone}"
       '';
 
-    services.httpd.extraModules = mkBefore [
+    services.httpd.extraModules = lib.mkBefore [
       # HTTP authentication mechanisms: basic and digest.
       "auth_basic" "auth_digest"
 
@@ -747,7 +747,7 @@ in
     systemd.services.httpd = {
         description = "Apache HTTPD";
         wantedBy = [ "multi-user.target" ];
-        wants = concatLists (map (certName: [ "acme-finished-${certName}.target" ]) vhostCertNames);
+        wants = lib.concatLists (map (certName: [ "acme-finished-${certName}.target" ]) vhostCertNames);
         after = [ "network.target" ]
           ++ map (certName: "acme-selfsigned-${certName}.service") vhostCertNames
           ++ map (certName: "acme-${certName}.service") independentCertNames; # avoid loading self-signed key w/ real cert, or vice-versa
@@ -793,7 +793,7 @@ in
     systemd.services.httpd-config-reload = let
       sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
       sslTargets = map (certName: "acme-finished-${certName}.target") vhostCertNames;
-    in mkIf (vhostCertNames != []) {
+    in lib.mkIf (vhostCertNames != []) {
       wantedBy = sslServices ++ [ "multi-user.target" ];
       # Before the finished targets, after the renew services.
       # This service might be needed for HTTP-01 challenges, but we only want to confirm
diff --git a/nixos/modules/services/web-servers/apache-httpd/location-options.nix b/nixos/modules/services/web-servers/apache-httpd/location-options.nix
index 3ec1b8e743a3..272fe7ba799b 100644
--- a/nixos/modules/services/web-servers/apache-httpd/location-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/location-options.nix
@@ -4,9 +4,7 @@
   name,
   ...
 }:
-let
-  inherit (lib) lib.mkOption types;
-in
+
 {
   options = {
 
diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
index b8fa94fbfe5b..5a4b20686f12 100644
--- a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
@@ -4,14 +4,7 @@
   name,
   ...
 }:
-let
-  inherit (lib)
-    literalExpression
-    lib.mkOption
-    nameValuePair
-    types
-    ;
-in
+
 {
   options = {
 
@@ -36,8 +29,7 @@ in
 
     listen = lib.mkOption {
       type =
-        with lib.types;
-        listOf (submodule ({
+        lib.types.listOf (lib.types.submodule ({
           options = {
             port = lib.mkOption {
               type = lib.types.port;
@@ -206,7 +198,7 @@ in
     };
 
     servedDirs = lib.mkOption {
-      type = lib.types.listOf types.attrs;
+      type = lib.types.listOf lib.types.attrs;
       default = [ ];
       example = [
         {
@@ -220,7 +212,7 @@ in
     };
 
     servedFiles = lib.mkOption {
-      type = lib.types.listOf types.attrs;
+      type = lib.types.listOf lib.types.attrs;
       default = [ ];
       example = [
         {
@@ -314,7 +306,7 @@ in
   config = {
 
     locations = builtins.listToAttrs (
-      map (elem: nameValuePair elem.urlPath { alias = elem.file; }) config.servedFiles
+      map (elem: lib.nameValuePair elem.urlPath { alias = elem.file; }) config.servedFiles
     );
 
   };
diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
index 95991de5ec65..9cde54f9d2e3 100644
--- a/nixos/modules/services/web-servers/caddy/vhost-options.nix
+++ b/nixos/modules/services/web-servers/caddy/vhost-options.nix
@@ -5,9 +5,7 @@
   name,
   ...
 }:
-let
-  inherit (lib) literalExpression lib.mkOption types;
-in
+
 {
   options = {
 
diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
index 98efafa10e9c..fa9d2b7fb72e 100644
--- a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
+++ b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
@@ -1,33 +1,24 @@
 { config, lib, ... }:
 
 let
-  inherit (lib)
-    genAttrs
-    maintainers
-    mkAliasOptionModule
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    types
-    ;
   cfg = config.services.nginx.tailscaleAuth;
   cfgAuth = config.services.tailscaleAuth;
 in
 {
   imports = [
-    (mkAliasOptionModule
+    (lib.mkAliasOptionModule
       [ "services" "nginx" "tailscaleAuth" "package" ]
       [ "services" "tailscaleAuth" "package" ]
     )
-    (mkAliasOptionModule
+    (lib.mkAliasOptionModule
       [ "services" "nginx" "tailscaleAuth" "user" ]
       [ "services" "tailscaleAuth" "user" ]
     )
-    (mkAliasOptionModule
+    (lib.mkAliasOptionModule
       [ "services" "nginx" "tailscaleAuth" "group" ]
       [ "services" "tailscaleAuth" "group" ]
     )
-    (mkAliasOptionModule
+    (lib.mkAliasOptionModule
       [ "services" "nginx" "tailscaleAuth" "socketPath" ]
       [ "services" "tailscaleAuth" "socketPath" ]
     )
@@ -66,7 +57,7 @@ in
       wants = [ "nginx.service" ];
     };
 
-    services.nginx.virtualHosts = genAttrs cfg.virtualHosts (vhost: {
+    services.nginx.virtualHosts = lib.genAttrs cfg.virtualHosts (vhost: {
       locations."/auth" = {
         extraConfig = ''
           internal;
diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 8051ca554660..bcfc1b54bb89 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -7,16 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    concatMapStrings
-    literalExpression
-    mkDefault
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    types
-    ;
-
   cfg = config.services.xserver.desktopManager.budgie;
 
   nixos-background-light = pkgs.nixos-artwork.wallpapers.nineish;
@@ -131,7 +121,7 @@ in
     services.xserver.desktopManager.budgie.sessionPath = [ pkgs.budgie-desktop-view ];
 
     environment.extraInit = ''
-      ${concatMapStrings (p: ''
+      ${lib.concatMapStrings (p: ''
         if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
           export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
         fi
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 879e131b3357..3e866b220bc8 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -1,8 +1,6 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) lib.mkOption types;
-
   xcfg = config.services.xserver;
   cfg = xcfg.desktopManager;
 
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 31077dbd5abf..b7843874e87c 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -7,14 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    lib.mkOption
-    types
-    mkDefault
-    mkEnableOption
-    literalExpression
-    ;
-
   cfg = config.services.xserver.desktopManager.gnome;
   serviceCfg = config.services.gnome;
 
@@ -42,7 +34,7 @@ let
     inherit flashbackEnabled nixos-background-dark nixos-background-light;
   };
 
-  nixos-background-info = pkgs.writeTextFile rec {
+  nixos-background-info = pkgs.writeTextFile {
     name = "nixos-background-info";
     text = ''
       <?xml version="1.0"?>
@@ -73,7 +65,7 @@ let
     ++ cfg.flashback.customSessions;
 
   notExcluded =
-    pkg: mkDefault (utils.disablePackageByName pkg config.environment.gnome.excludePackages);
+    pkg: lib.mkDefault (utils.disablePackageByName pkg config.environment.gnome.excludePackages);
 
 in
 
@@ -138,14 +130,14 @@ in
         description = "List of packages for which gsettings are overridden.";
       };
 
-      debug = mkEnableOption "pkgs.gnome-session debug messages";
+      debug = lib.mkEnableOption "pkgs.gnome-session debug messages";
 
       flashback = {
-        enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
+        enableMetacity = lib.mkEnableOption "the standard GNOME Flashback session with Metacity";
 
         customSessions = lib.mkOption {
           type = lib.types.listOf (
-            types.submodule {
+            lib.types.submodule {
               options = {
                 wmName = lib.mkOption {
                   type = lib.types.strMatching "[a-zA-Z0-9_-]+";
@@ -347,7 +339,7 @@ in
       services.gnome.gnome-user-share.enable = lib.mkDefault true;
       services.gnome.rygel.enable = lib.mkDefault true;
       services.gvfs.enable = true;
-      services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (mkDefault true));
+      services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (lib.mkDefault true));
 
       systemd.packages = [
         pkgs.gnome-session
diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
index a06576640ef9..e16eace5407c 100644
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ b/nixos/modules/services/x11/desktop-managers/phosh.nix
@@ -97,7 +97,7 @@ let
     };
   };
 
-  lib.optionalKV = k: v: lib.optionalString (v != null) "${k} = ${builtins.toString v}";
+  optionalKV = k: v: lib.optionalString (v != null) "${k} = ${builtins.toString v}";
 
   renderPhocOutput = name: output: let
     modelines = if builtins.isList output.modeline
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 58e01237ea85..cf9c02b1913d 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -26,11 +26,6 @@ let
         emptyValue.value = {};
       };
 
-  inherit (lib)
-    getBin lib.optionalAttrs literalExpression
-    mkRemovedOptionModule mkRenamedOptionModule
-    mkDefault mkIf mkMerge lib.mkOption mkPackageOption types;
-
   activationScript = ''
     ${set_XDG_CONFIG_HOME}
 
@@ -55,7 +50,7 @@ let
     # Qt from doing this wackiness in the first place.
     trolltech_conf="''${XDG_CONFIG_HOME}/Trolltech.conf"
     if [ -e "$trolltech_conf" ]; then
-      ${getBin pkgs.gnused}/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
+      ${lib.getBin pkgs.gnused}/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
     fi
 
     # Remove the kbuildsyscoca5 cache. It will be regenerated
@@ -106,7 +101,7 @@ in
         default = true;
       };
 
-      notoPackage = mkPackageOption pkgs "Noto fonts" {
+      notoPackage = lib.mkPackageOption pkgs "Noto fonts" {
         default = [ "noto-fonts" ];
         example = "noto-fonts-lgc-plus";
       };
@@ -174,14 +169,14 @@ in
           owner = "root";
           group = "root";
           capabilities = "cap_sys_nice+ep";
-          source = "${getBin pkgs.plasma5Packages.kwin}/bin/kwin_wayland";
+          source = "${lib.getBin pkgs.plasma5Packages.kwin}/bin/kwin_wayland";
         };
       } // lib.optionalAttrs (!cfg.runUsingSystemd) {
         start_kdeinit = {
           setuid = true;
           owner = "root";
           group = "root";
-          source = "${getBin pkgs.plasma5Packages.kinit}/libexec/kf5/start_kdeinit";
+          source = "${lib.getBin pkgs.plasma5Packages.kinit}/libexec/kf5/start_kdeinit";
         };
       };
 
@@ -345,7 +340,7 @@ in
       # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
       systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;
       services.power-profiles-daemon.enable = lib.mkDefault true;
-      services.system-config-printer.enable = lib.mkIf config.services.printing.enable (mkDefault true);
+      services.system-config-printer.enable = lib.mkIf config.services.printing.enable (lib.mkDefault true);
       services.udisks2.enable = true;
       services.upower.enable = config.powerManagement.enable;
       services.libinput.enable = lib.mkDefault true;
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 8ab3759cb7fc..62a23d06e4d4 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -10,8 +10,6 @@
 { config, lib, options, pkgs, ... }:
 
 let
-  inherit (lib) lib.mkOption types literalExpression lib.optionalString;
-
   cfg = config.services.xserver;
   xorg = pkgs.xorg;
 
@@ -180,7 +178,7 @@ in
 
       session = lib.mkOption {
         default = [];
-        type = lib.types.listOf types.attrs;
+        type = lib.types.listOf lib.types.attrs;
         example = lib.literalExpression
           ''
             [ { manage = "desktop";
@@ -209,7 +207,7 @@ in
       };
 
       importedVariables = lib.mkOption {
-        type = lib.types.listOf (types.strMatching "[a-zA-Z_][a-zA-Z0-9_]*");
+        type = lib.types.listOf (lib.types.strMatching "[a-zA-Z_][a-zA-Z0-9_]*");
         visible = false;
         description = ''
           Environment variables to import into the systemd user environment.
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 00ab27b6c7e2..6cb04940c505 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -1,7 +1,6 @@
 { config, lib, ... }:
 
 let
-  inherit (lib) lib.mkOption types;
   cfg = config.services.xserver.windowManager;
 in
 
diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
index 3717273828ef..99ad2f09f58e 100644
--- a/nixos/modules/system/activation/activatable-system.nix
+++ b/nixos/modules/system/activation/activatable-system.nix
@@ -7,11 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    lib.mkOption
-    types
-    ;
-
   systemBuilderArgs = {
     activationScript = config.system.activationScripts.script;
     dryActivationScript = config.system.dryActivationScript;
diff --git a/nixos/modules/system/activation/specialisation.nix b/nixos/modules/system/activation/specialisation.nix
index d9aee8e875f6..a33182b09ada 100644
--- a/nixos/modules/system/activation/specialisation.nix
+++ b/nixos/modules/system/activation/specialisation.nix
@@ -8,21 +8,13 @@
 }:
 
 let
-  inherit (lib)
-    concatStringsSep
-    mapAttrs
-    mapAttrsToList
-    lib.mkOption
-    types
-    ;
-
   # This attribute is responsible for creating boot entries for
   # child configuration. They are only (directly) accessible
   # when the parent configuration is boot default. For example,
   # you can provide an easy way to boot the same configuration
   # as you use, but with another kernel
   # !!! fix this
-  children = mapAttrs (
+  children = lib.mapAttrs (
     childName: childConfig: childConfig.configuration.system.build.toplevel
   ) config.specialisation;
 
@@ -52,7 +44,7 @@ in
         ```
       '';
       type = lib.types.attrsOf (
-        types.submodule (
+        lib.types.submodule (
           local@{ ... }:
           let
             extend = if local.config.inheritParentConfig then extendModules else noUserModules.extendModules;
@@ -87,7 +79,7 @@ in
     system.systemBuilderCommands = ''
       mkdir $out/specialisation
       ${lib.concatStringsSep "\n" (
-        mapAttrsToList (name: path: "ln -s ${path} $out/specialisation/${name}") children
+        lib.mapAttrsToList (name: path: "ln -s ${path} $out/specialisation/${name}") children
       )}
     '';
   };
diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 4b2dd90c46ba..5817a6c804c1 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -5,13 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    lib.mkOption
-    mkDefault
-    types
-    lib.optionalString
-    ;
-
   cfg = config.boot.binfmt;
 
   makeBinfmtLine =
@@ -189,7 +182,7 @@ in
         '';
 
         type = lib.types.attrsOf (
-          types.submodule (
+          lib.types.submodule (
             { config, ... }:
             {
               options = {
@@ -314,7 +307,7 @@ in
           support your new systems.
           Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.
         '';
-        type = lib.types.listOf (types.enum (builtins.attrNames magics));
+        type = lib.types.listOf (lib.types.enum (builtins.attrNames magics));
       };
 
       addEmulatedSystemsToNixSandbox = lib.mkOption {
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index a5605581d17a..92f05b9f4ff9 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -1,32 +1,6 @@
 { config, options, lib, pkgs, ... }:
 
 let
-  inherit (lib)
-    all
-    concatMap
-    concatMapStrings
-    concatStrings
-    escapeShellArg
-    flip
-    foldr
-    forEach
-    hasPrefix
-    mapAttrsToList
-    literalExpression
-    makeBinPath
-    mkDefault
-    mkIf
-    mkMerge
-    lib.mkOption
-    mkRemovedOptionModule
-    mkRenamedOptionModule
-    lib.optional
-    lib.optionals
-    lib.optionalString
-    replaceStrings
-    types
-  ;
-
   cfg = config.boot.loader.grub;
 
   efi = config.boot.loader.efi;
@@ -55,7 +29,7 @@ let
   grubConfig = args:
     let
       efiSysMountPoint = if args.efiSysMountPoint == null then args.path else args.efiSysMountPoint;
-      efiSysMountPoint' = replaceStrings [ "/" ] [ "-" ] efiSysMountPoint;
+      efiSysMountPoint' = lib.replaceStrings [ "/" ] [ "-" ] efiSysMountPoint;
     in
     pkgs.writeText "grub-config.xml" (builtins.toXML
     { splashImage = f cfg.splashImage;
@@ -99,15 +73,15 @@ let
              else "${convertedFont}");
     });
 
-  bootDeviceCounters = foldr (device: attr: attr // { ${device} = (attr.${device} or 0) + 1; }) {}
-    (concatMap (args: args.devices) cfg.mirroredBoots);
+  bootDeviceCounters = lib.foldr (device: attr: attr // { ${device} = (attr.${device} or 0) + 1; }) {}
+    (lib.concatMap (args: args.devices) cfg.mirroredBoots);
 
   convertedFont = (pkgs.runCommand "grub-font-converted.pf2" {}
            (builtins.concatStringsSep " "
              ([ "${realGrub}/bin/grub-mkfont"
                cfg.font
                "--output" "$out"
-             ] ++ (optional (cfg.fontSize!=null) "--size ${toString cfg.fontSize}")))
+             ] ++ (lib.optional (cfg.fontSize!=null) "--size ${toString cfg.fontSize}")))
          );
 
   defaultSplash = pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath;
@@ -173,7 +147,7 @@ in
           (as opposed to external files) will be copied into the Nix store, and
           will be visible to all local users.
         '';
-        type = lib.types.attrsOf (types.submodule {
+        type = lib.types.attrsOf (lib.types.submodule {
           options = {
             hashedPasswordFile = lib.mkOption {
               example = "/path/to/file";
@@ -405,7 +379,7 @@ in
       };
 
       extraFiles = lib.mkOption {
-        type = lib.types.attrsOf types.path;
+        type = lib.types.attrsOf lib.types.path;
         default = {};
         example = lib.literalExpression ''
           { "memtest.bin" = "''${pkgs.memtest86plus}/memtest.bin"; }
@@ -582,7 +556,7 @@ in
 
       default = lib.mkOption {
         default = "0";
-        type = lib.types.either types.int types.str;
+        type = lib.types.either lib.types.int lib.types.str;
         apply = toString;
         description = ''
           Index of the default menu item to be booted.
@@ -742,7 +716,7 @@ in
         #!${pkgs.runtimeShell}
         set -e
         ${lib.optionalString cfg.enableCryptodisk "export GRUB_ENABLE_CRYPTODISK=y"}
-      '' + flip concatMapStrings cfg.mirroredBoots (args: ''
+      '' + lib.flip lib.concatMapStrings cfg.mirroredBoots (args: ''
         ${perl}/bin/perl ${install-grub-pl} ${grubConfig args} $@
       '') + cfg.extraInstallCommands);
 
@@ -755,7 +729,7 @@ in
       environment.systemPackages = lib.mkIf (grub != null) [ grub ];
 
       boot.loader.grub.extraPrepareConfig =
-        concatStrings (mapAttrsToList (n: v: ''
+        lib.concatStrings (lib.mapAttrsToList (n: v: ''
           ${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}/"${lib.escapeShellArg n}
         '') config.boot.loader.grub.extraFiles);
 
@@ -766,7 +740,7 @@ in
             + "'boot.loader.grub.mirroredBoots' to make the system bootable.";
         }
         {
-          assertion = cfg.efiSupport || all (c: c < 2) (mapAttrsToList (n: c: if n == "nodev" then 0 else c) bootDeviceCounters);
+          assertion = cfg.efiSupport || lib.all (c: c < 2) (lib.mapAttrsToList (n: c: if n == "nodev" then 0 else c) bootDeviceCounters);
           message = "You cannot have duplicated devices in mirroredBoots";
         }
         {
@@ -781,21 +755,21 @@ in
           assertion = !(options.boot.loader.grub.version.isDefined && cfg.version == 1);
           message = "Support for version 0.9x of GRUB was removed after being unsupported upstream for around a decade";
         }
-      ] ++ flip concatMap cfg.mirroredBoots (args: [
+      ] ++ lib.flip lib.concatMap cfg.mirroredBoots (args: [
         {
           assertion = args.devices != [ ];
           message = "A boot path cannot have an empty devices string in ${args.path}";
         }
         {
-          assertion = hasPrefix "/" args.path;
+          assertion = lib.hasPrefix "/" args.path;
           message = "Boot paths must be absolute, not ${args.path}";
         }
         {
-          assertion = if args.efiSysMountPoint == null then true else hasPrefix "/" args.efiSysMountPoint;
+          assertion = if args.efiSysMountPoint == null then true else lib.hasPrefix "/" args.efiSysMountPoint;
           message = "EFI paths must be absolute, not ${args.efiSysMountPoint}";
         }
-      ] ++ forEach args.devices (device: {
-        assertion = device == "nodev" || hasPrefix "/" device;
+      ] ++ lib.forEach args.devices (device: {
+        assertion = device == "nodev" || lib.hasPrefix "/" device;
         message = "GRUB devices must be absolute paths, not ${device} in ${args.path}";
       }));
     })
diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
index 300e4f9e18f4..4ee13aa52c68 100644
--- a/nixos/modules/system/boot/uvesafb.nix
+++ b/nixos/modules/system/boot/uvesafb.nix
@@ -6,12 +6,6 @@
 }:
 let
   cfg = config.boot.uvesafb;
-  inherit (lib)
-    mkIf
-    mkEnableOption
-    lib.mkOption
-    types
-    ;
 in
 {
   options = {
diff --git a/nixos/modules/system/build.nix b/nixos/modules/system/build.nix
index e6bb8b1f412a..de3ae9873b6d 100644
--- a/nixos/modules/system/build.nix
+++ b/nixos/modules/system/build.nix
@@ -1,7 +1,4 @@
 { lib, ... }:
-let
-  inherit (lib) lib.mkOption types;
-in
 {
   options = {
 
diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index f37ff4c2e512..b033ad2505a5 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -7,21 +7,6 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    lib.mkOption
-    types
-    mkMerge
-    mkIf
-    lib.optionals
-    mkDefault
-    nameValuePair
-    listToAttrs
-    filterAttrs
-    mapAttrsToList
-    foldl'
-    ;
-
   inInitrd = config.boot.initrd.supportedFilesystems.btrfs or false;
   inSystem = config.boot.supportedFilesystems.btrfs or false;
 
@@ -120,12 +105,12 @@ in
         let
           isDeviceInList = list: device: builtins.filter (e: e.device == device) list != [ ];
 
-          uniqueDeviceList = foldl' (acc: e: if isDeviceInList acc e.device then acc else acc ++ [ e ]) [ ];
+          uniqueDeviceList = lib.foldl' (acc: e: if isDeviceInList acc e.device then acc else acc ++ [ e ]) [ ];
         in
-        mkDefault (
+        lib.mkDefault (
           map (e: e.mountPoint) (
             uniqueDeviceList (
-              mapAttrsToList (name: fs: {
+              lib.mapAttrsToList (name: fs: {
                 mountPoint = fs.mountPoint;
                 device = fs.device;
               }) (lib.filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems)
@@ -144,7 +129,7 @@ in
             let
               fs' = utils.escapeSystemdPath fs;
             in
-            nameValuePair "btrfs-scrub-${fs'}" {
+            lib.nameValuePair "btrfs-scrub-${fs'}" {
               description = "regular btrfs scrub timer on ${fs}";
 
               wantedBy = [ "timers.target" ];
@@ -155,7 +140,7 @@ in
               };
             };
         in
-        listToAttrs (map scrubTimer cfgScrub.fileSystems);
+        lib.listToAttrs (map scrubTimer cfgScrub.fileSystems);
 
       systemd.services =
         let
@@ -164,7 +149,7 @@ in
             let
               fs' = utils.escapeSystemdPath fs;
             in
-            nameValuePair "btrfs-scrub-${fs'}" {
+            lib.nameValuePair "btrfs-scrub-${fs'}" {
               description = "btrfs scrub on ${fs}";
               # scrub prevents suspend2ram or proper shutdown
               conflicts = [
@@ -189,7 +174,7 @@ in
               };
             };
         in
-        listToAttrs (map scrubService cfgScrub.fileSystems);
+        lib.listToAttrs (map scrubService cfgScrub.fileSystems);
     })
   ];
 }
diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
index 7536edf8961c..3ae0a217ff2e 100644
--- a/nixos/modules/virtualisation/build-vm.nix
+++ b/nixos/modules/virtualisation/build-vm.nix
@@ -5,11 +5,6 @@
   ...
 }:
 let
-
-  inherit (lib)
-    lib.mkOption
-    ;
-
   vmVariant = extendModules {
     modules = [ ./qemu-vm.nix ];
   };
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 4879b0cc01df..2f2d5b3b5071 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -6,9 +6,6 @@
 }:
 let
   cfg = config.virtualisation.containers;
-
-  inherit (lib) literalExpression lib.mkOption types;
-
   toml = pkgs.formats.toml { };
 in
 {
diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
index 9ea95f753a3d..837524111ce6 100644
--- a/nixos/modules/virtualisation/google-compute-config.nix
+++ b/nixos/modules/virtualisation/google-compute-config.nix
@@ -1,15 +1,5 @@
 { config, lib, pkgs, ... }:
 
-let
-  inherit (lib)
-    boolToString
-    mkDefault
-    mkIf
-    lib.optional
-    readFile
-  ;
-in
-
 {
   imports = [
     ../profiles/headless.nix
@@ -90,7 +80,7 @@ in
 
   users.groups.google-sudoers = lib.mkIf config.users.mutableUsers { };
 
-  boot.extraModprobeConfig = readFile "${pkgs.google-guest-configs}/etc/modprobe.d/gce-blacklist.conf";
+  boot.extraModprobeConfig = lib.readFile "${pkgs.google-guest-configs}/etc/modprobe.d/gce-blacklist.conf";
 
   environment.etc."sysctl.d/60-gce-network-security.conf".source = "${pkgs.google-guest-configs}/etc/sysctl.d/60-gce-network-security.conf";
 
@@ -99,7 +89,7 @@ in
     useradd_cmd = useradd -m -s /run/current-system/sw/bin/bash -p * {user}
 
     [Daemons]
-    accounts_daemon = ${boolToString config.users.mutableUsers}
+    accounts_daemon = ${lib.boolToString config.users.mutableUsers}
 
     [InstanceSetup]
     # Make sure GCE image does not replace host key that NixOps sets.
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 6134648ec3c4..98a7b79fa3eb 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -3,8 +3,6 @@ let
   cfg = config.virtualisation.podman;
   json = pkgs.formats.json { };
 
-  inherit (lib) lib.mkOption types;
-
   # Provides a fake "docker" binary mapping to podman
   dockerCompat = pkgs.runCommand "${cfg.package.pname}-docker-compat-${cfg.package.version}"
     {
diff --git a/nixos/modules/virtualisation/podman/network-socket-ghostunnel.nix b/nixos/modules/virtualisation/podman/network-socket-ghostunnel.nix
index 92bd1c3bf9bc..54d2c6f5fbb5 100644
--- a/nixos/modules/virtualisation/podman/network-socket-ghostunnel.nix
+++ b/nixos/modules/virtualisation/podman/network-socket-ghostunnel.nix
@@ -5,11 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    lib.mkOption
-    types
-    ;
-
   cfg = config.virtualisation.podman.networkSocket;
 
 in
diff --git a/nixos/modules/virtualisation/podman/network-socket.nix b/nixos/modules/virtualisation/podman/network-socket.nix
index dd2179372a86..a9ebc056ad62 100644
--- a/nixos/modules/virtualisation/podman/network-socket.nix
+++ b/nixos/modules/virtualisation/podman/network-socket.nix
@@ -5,11 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    lib.mkOption
-    types
-    ;
-
   cfg = config.virtualisation.podman.networkSocket;
 
 in
diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index e8ce3e91cb87..7980be95cbeb 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -5,18 +5,6 @@
   ...
 }:
 let
-  inherit (lib)
-    getExe'
-    literalExpression
-    maintainers
-    mkEnableOption
-    mkIf
-    lib.mkOption
-    mkRenamedOptionModule
-    lib.optionals
-    lib.optionalString
-    types
-    ;
   cfg = config.virtualisation.vmware.guest;
   xf86inputvmmouse = pkgs.xorg.xf86inputvmmouse;
 in
@@ -65,7 +53,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "display-manager.service" ];
       unitConfig.ConditionVirtualization = "vmware";
-      serviceConfig.ExecStart = getExe' cfg.package "vmtoolsd";
+      serviceConfig.ExecStart = lib.getExe' cfg.package "vmtoolsd";
     };
 
     # Mount the vmblock for drag-and-drop and copy-and-paste.
@@ -76,7 +64,7 @@ in
           "https://github.com/vmware/open-vm-tools/blob/master/open-vm-tools/vmblock-fuse/design.txt"
         ];
         unitConfig.ConditionVirtualization = "vmware";
-        what = getExe' cfg.package "vmware-vmblock-fuse";
+        what = lib.getExe' cfg.package "vmware-vmblock-fuse";
         where = "/run/vmblock-fuse";
         type = "fuse";
         options = "subtype=vmware-vmblock,default_permissions,allow_other";
@@ -88,7 +76,7 @@ in
       setuid = true;
       owner = "root";
       group = "root";
-      source = getExe' cfg.package "vmware-user-suid-wrapper";
+      source = lib.getExe' cfg.package "vmware-user-suid-wrapper";
     };
 
     environment.etc.vmware-tools.source = "${cfg.package}/etc/vmware-tools/*";
@@ -106,7 +94,7 @@ in
       '';
 
       displayManager.sessionCommands = ''
-        ${getExe' cfg.package "vmware-user-suid-wrapper"}
+        ${lib.getExe' cfg.package "vmware-user-suid-wrapper"}
       '';
     };
 
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 957b80d8f886..b7b96ff4a913 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -9,33 +9,6 @@
 
 let
   inherit (builtins) readFile;
-  inherit (lib.modules) mkRemovedOptionModule mkRenamedOptionModule mkIf;
-  inherit (lib.options)
-    lib.mkOption
-    mkEnableOption
-    literalExpression
-    mkPackageOption
-    ;
-  inherit (lib.types)
-    listOf
-    str
-    ints
-    lines
-    enum
-    path
-    submodule
-    addCheck
-    float
-    bool
-    int
-    nullOr
-    ;
-  inherit (lib.lists) lib.optional lib.optionals;
-  inherit (lib.strings) hasSuffix lib.optionalString;
-  inherit (lib.meta) getExe;
-  inherit (lib.attrsets) lib.optionalAttrs;
-  inherit (lib.trivial) boolToString;
-  inherit (lib.teams.xen) members;
 
   cfg = config.virtualisation.xen;
 
@@ -154,10 +127,10 @@ in
 
     enable = lib.mkEnableOption "the Xen Project Hypervisor, a virtualisation technology defined as a *type-1 hypervisor*, which allows multiple virtual machines, known as *domains*, to run concurrently on the physical machine. NixOS runs as the privileged *Domain 0*. This option requires a reboot into a Xen kernel to take effect";
 
-    debug = mkEnableOption "Xen debug features for Domain 0. This option enables some hidden debugging tests and features, and should not be used in production";
+    debug = lib.mkEnableOption "Xen debug features for Domain 0. This option enables some hidden debugging tests and features, and should not be used in production";
 
     trace = lib.mkOption {
-      type = bool;
+      type = lib.types.bool;
       default = cfg.debug;
       defaultText = lib.literalExpression "false";
       example = true;
@@ -171,7 +144,7 @@ in
         default = [ "qemu_xen" ];
       };
       pidFile = lib.mkOption {
-        type = path;
+        type = lib.types.path;
         default = "/run/xen/qemu-dom0.pid";
         example = "/var/run/xen/qemu-dom0.pid";
         description = "Path to the QEMU PID file.";
@@ -187,7 +160,7 @@ in
           "vga=ask"
         ]
       '';
-      type = listOf str;
+      type = lib.types.listOf lib.types.str;
       description = ''
         Xen Command Line parameters passed to Domain 0 at boot time.
         Note: these are different from `boot.kernelParams`. See
@@ -197,7 +170,7 @@ in
 
     efi = {
       bootBuilderVerbosity = lib.mkOption {
-        type = enum [
+        type = lib.types.enum [
           "default"
           "info"
           "debug"
@@ -222,7 +195,7 @@ in
       };
 
       path = lib.mkOption {
-        type = path;
+        type = lib.types.path;
         default = "${cfg.package.boot}/${cfg.package.efi}";
         defaultText = lib.literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.efi}";
         example = lib.literalExpression "\${config.virtualisation.xen.package}/boot/efi/efi/nixos/xen-\${config.virtualisation.xen.package.version}.efi";
@@ -240,7 +213,7 @@ in
       maxVCPUs = lib.mkOption {
         default = 0;
         example = 4;
-        type = ints.unsigned;
+        type = lib.types.ints.unsigned;
         description = ''
           Amount of virtual CPU cores allocated to Domain 0 on boot.
           If set to 0, all cores are assigned to Domain 0, and
@@ -251,7 +224,7 @@ in
       memory = lib.mkOption {
         default = 0;
         example = 512;
-        type = ints.unsigned;
+        type = lib.types.ints.unsigned;
         description = ''
           Amount of memory (in MiB) allocated to Domain 0 on boot.
           If set to 0, all memory is assigned to Domain 0, and
@@ -263,7 +236,7 @@ in
         default = cfg.dom0Resources.memory;
         defaultText = lib.literalExpression "config.virtualisation.xen.dom0Resources.memory";
         example = 1024;
-        type = ints.unsigned;
+        type = lib.types.ints.unsigned;
         description = ''
           Maximum amount of memory (in MiB) that Domain 0 can
           dynamically allocate to itself. Does nothing if set
@@ -275,7 +248,7 @@ in
 
     domains = {
       extraConfig = lib.mkOption {
-        type = lines;
+        type = lib.types.lines;
         default = "";
         example = ''
           XENDOMAINS_SAVE=/persist/xen/save
@@ -292,7 +265,7 @@ in
 
     store = {
       path = lib.mkOption {
-        type = path;
+        type = lib.types.path;
         default = "${cfg.package}/bin/oxenstored";
         defaultText = lib.literalExpression "\${config.virtualisation.xen.package}/bin/oxenstored";
         example = lib.literalExpression "\${config.virtualisation.xen.package}/bin/xenstored";
@@ -303,11 +276,11 @@ in
         '';
       };
       type = lib.mkOption {
-        type = enum [
+        type = lib.types.enum [
           "c"
           "ocaml"
         ];
-        default = if (hasSuffix "oxenstored" cfg.store.path) then "ocaml" else "c";
+        default = if (lib.hasSuffix "oxenstored" cfg.store.path) then "ocaml" else "c";
         internal = true;
         readOnly = true;
         description = "Helper internal option that determines the type of the Xen Store Daemon based on cfg.store.path.";
@@ -327,34 +300,34 @@ in
           The OCaml-based Xen Store Daemon configuration. This
           option does nothing with the C-based `xenstored`.
         '';
-        type = submodule {
+        type = lib.types.submodule {
           options = {
             pidFile = lib.mkOption {
               default = "/run/xen/xenstored.pid";
               example = "/var/run/xen/xenstored.pid";
-              type = path;
+              type = lib.types.path;
               description = "Path to the Xen Store Daemon PID file.";
             };
             testEAGAIN = lib.mkOption {
               default = cfg.debug;
               defaultText = lib.literalExpression "config.virtualisation.xen.debug";
               example = true;
-              type = bool;
+              type = lib.types.bool;
               visible = false;
               description = "Randomly fail a transaction with EAGAIN. This option is used for debugging purposes only.";
             };
             enableMerge = lib.mkOption {
               default = true;
               example = false;
-              type = bool;
+              type = lib.types.bool;
               description = "Whether to enable transaction merge support.";
             };
             conflict = {
               burstLimit = lib.mkOption {
                 default = 5.0;
                 example = 15.0;
-                type = addCheck (
-                  float
+                type = lib.types.addCheck (
+                  lib.types.float
                   // {
                     name = "nonnegativeFloat";
                     description = "nonnegative floating point number, meaning >=0";
@@ -375,7 +348,7 @@ in
               maxHistorySeconds = lib.mkOption {
                 default = 5.0e-2;
                 example = 1.0;
-                type = addCheck (float // { description = "nonnegative floating point number, meaning >=0"; }) (
+                type = lib.types.addCheck (lib.types.float // { description = "nonnegative floating point number, meaning >=0"; }) (
                   n: n >= 0
                 );
                 description = ''
@@ -390,7 +363,7 @@ in
               rateLimitIsAggregate = lib.mkOption {
                 default = true;
                 example = false;
-                type = bool;
+                type = lib.types.bool;
                 description = ''
                   If the conflict.rateLimitIsAggregate option is `true`, then after each
                   tick one point of conflict-credit is given to just one domain: the
@@ -414,13 +387,13 @@ in
               enable = lib.mkOption {
                 default = true;
                 example = false;
-                type = bool;
+                type = lib.types.bool;
                 description = "Whether to enable the node permission system.";
               };
               enableWatch = lib.mkOption {
                 default = true;
                 example = false;
-                type = bool;
+                type = lib.types.bool;
                 description = ''
                   Whether to enable the watch permission system.
 
@@ -438,62 +411,62 @@ in
               enable = lib.mkOption {
                 default = true;
                 example = false;
-                type = bool;
+                type = lib.types.bool;
                 description = "Whether to enable the quota system.";
               };
               maxEntity = lib.mkOption {
                 default = 1000;
                 example = 1024;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Entity limit for transactions.";
               };
               maxSize = lib.mkOption {
                 default = 2048;
                 example = 4096;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Size limit for transactions.";
               };
               maxWatch = lib.mkOption {
                 default = 100;
                 example = 256;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Maximum number of watches by the Xenstore Watchdog.";
               };
               transaction = lib.mkOption {
                 default = 10;
                 example = 50;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Maximum number of transactions.";
               };
               maxRequests = lib.mkOption {
                 default = 1024;
                 example = 1024;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Maximum number of requests per transaction.";
               };
               maxPath = lib.mkOption {
                 default = 1024;
                 example = 1024;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Path limit for the quota system.";
               };
               maxOutstanding = lib.mkOption {
                 default = 1024;
                 example = 1024;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Maximum outstanding requests, i.e. in-flight requests / domain.";
               };
               maxWatchEvents = lib.mkOption {
                 default = 1024;
                 example = 2048;
-                type = ints.positive;
+                type = lib.types.ints.positive;
                 description = "Maximum number of outstanding watch events per watch.";
               };
             };
             persistent = lib.mkOption {
               default = false;
               example = true;
-              type = bool;
+              type = lib.types.bool;
               description = "Whether to activate the filed base backend.";
             };
             xenstored = {
@@ -501,14 +474,14 @@ in
                 file = lib.mkOption {
                   default = "/var/log/xen/xenstored.log";
                   example = "/dev/null";
-                  type = path;
+                  type = lib.types.path;
                   description = "Path to the Xen Store log file.";
                 };
                 level = lib.mkOption {
                   default = if cfg.trace then "debug" else null;
                   defaultText = lib.literalExpression "if (config.virtualisation.xen.trace == true) then \"debug\" else null";
                   example = "error";
-                  type = nullOr (enum [
+                  type = lib.types.nullOr (lib.types.enum [
                     "debug"
                     "info"
                     "warn"
@@ -522,7 +495,7 @@ in
                 nbFiles = lib.mkOption {
                   default = 10;
                   example = 16;
-                  type = int;
+                  type = lib.types.int;
                   visible = false;
                   description = "Set `xenstored-log-nb-files`.";
                 };
@@ -531,27 +504,27 @@ in
                 file = lib.mkOption {
                   default = "/var/log/xen/xenstored-access.log";
                   example = "/var/log/security/xenstored-access.log";
-                  type = path;
+                  type = lib.types.path;
                   description = "Path to the Xen Store access log file.";
                 };
                 nbLines = lib.mkOption {
                   default = 13215;
                   example = 16384;
-                  type = int;
+                  type = lib.types.int;
                   visible = false;
                   description = "Set `access-log-nb-lines`.";
                 };
                 nbChars = lib.mkOption {
                   default = 180;
                   example = 256;
-                  type = int;
+                  type = lib.types.int;
                   visible = false;
                   description = "Set `acesss-log-nb-chars`.";
                 };
                 specialOps = lib.mkOption {
                   default = false;
                   example = true;
-                  type = bool;
+                  type = lib.types.bool;
                   visible = false;
                   description = "Set `access-log-special-ops`.";
                 };
@@ -560,7 +533,7 @@ in
                 kva = lib.mkOption {
                   default = "/proc/xen/xsd_kva";
                   example = cfg.store.settings.xenstored.xenfs.kva;
-                  type = path;
+                  type = lib.types.path;
                   visible = false;
                   description = ''
                     Path to the Xen Store Daemon KVA location inside the XenFS pseudo-filesystem.
@@ -570,7 +543,7 @@ in
                 port = lib.mkOption {
                   default = "/proc/xen/xsd_port";
                   example = cfg.store.settings.xenstored.xenfs.port;
-                  type = path;
+                  type = lib.types.path;
                   visible = false;
                   description = ''
                     Path to the Xen Store Daemon userspace port inside the XenFS pseudo-filesystem.
@@ -582,8 +555,8 @@ in
             ringScanInterval = lib.mkOption {
               default = 20;
               example = 30;
-              type = addCheck (
-                int
+              type = lib.types.addCheck (
+                lib.types.int
                 // {
                   name = "nonzeroInt";
                   description = "nonzero signed integer, meaning !=0";
@@ -702,7 +675,7 @@ in
 
       # See the `xenBootBuilder` script in the main `let...in` statement of this file.
       loader.systemd-boot.extraInstallCommands = ''
-        ${getExe xenBootBuilder} ${cfg.efi.bootBuilderVerbosity}
+        ${lib.getExe xenBootBuilder} ${cfg.efi.bootBuilderVerbosity}
       '';
     };
 
@@ -760,7 +733,7 @@ in
         // lib.optionalAttrs (cfg.store.type == "ocaml") {
           "xen/oxenstored.conf".text = ''
             pid-file = ${cfg.store.settings.pidFile}
-            test-eagain = ${boolToString cfg.store.settings.testEAGAIN}
+            test-eagain = ${lib.boolToString cfg.store.settings.testEAGAIN}
             merge-activate = ${toString cfg.store.settings.enableMerge}
             conflict-burst-limit = ${toString cfg.store.settings.conflict.burstLimit}
             conflict-max-history-seconds = ${toString cfg.store.settings.conflict.maxHistorySeconds}
@@ -776,7 +749,7 @@ in
             quota-path-max = ${toString cfg.store.settings.quota.maxPath}
             quota-maxoutstanding = ${toString cfg.store.settings.quota.maxOutstanding}
             quota-maxwatchevents = ${toString cfg.store.settings.quota.maxWatchEvents}
-            persistent = ${boolToString cfg.store.settings.persistent}
+            persistent = ${lib.boolToString cfg.store.settings.persistent}
             xenstored-log-file = ${cfg.store.settings.xenstored.log.file}
             xenstored-log-level = ${
               if isNull cfg.store.settings.xenstored.log.level then
@@ -788,7 +761,7 @@ in
             access-log-file = ${cfg.store.settings.xenstored.accessLog.file}
             access-log-nb-lines = ${toString cfg.store.settings.xenstored.accessLog.nbLines}
             acesss-log-nb-chars = ${toString cfg.store.settings.xenstored.accessLog.nbChars}
-            access-log-special-ops = ${boolToString cfg.store.settings.xenstored.accessLog.specialOps}
+            access-log-special-ops = ${lib.boolToString cfg.store.settings.xenstored.accessLog.specialOps}
             ring-scan-interval = ${toString cfg.store.settings.ringScanInterval}
             xenstored-kva = ${cfg.store.settings.xenstored.xenfs.kva}
             xenstored-port = ${cfg.store.settings.xenstored.xenfs.port}
@@ -871,5 +844,5 @@ in
       };
     };
   };
-  meta.maintainers = members;
+  meta.maintainers = lib.teams.xen.members;
 }
diff --git a/nixos/tests/alice-lg.nix b/nixos/tests/alice-lg.nix
index e59fdf2e78f2..a91bd51bac27 100644
--- a/nixos/tests/alice-lg.nix
+++ b/nixos/tests/alice-lg.nix
@@ -10,7 +10,6 @@
 
 let
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) lib.optionalString;
 in
 makeTest {
   name = "alice-lg";
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index 4ab2e81c5fb1..7c7cb406b5b5 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -11,7 +11,6 @@
 
 let
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) lib.optionalString;
 
   makeBird2Host =
     hostId:
diff --git a/nixos/tests/birdwatcher.nix b/nixos/tests/birdwatcher.nix
index 5b69238aea67..f8c324b3a182 100644
--- a/nixos/tests/birdwatcher.nix
+++ b/nixos/tests/birdwatcher.nix
@@ -10,7 +10,6 @@
 
 let
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) lib.optionalString;
 in
 makeTest {
   name = "birdwatcher";
diff --git a/nixos/tests/calibre-server.nix b/nixos/tests/calibre-server.nix
index b7638995e4b3..77c058aa3083 100644
--- a/nixos/tests/calibre-server.nix
+++ b/nixos/tests/calibre-server.nix
@@ -6,14 +6,7 @@
 
 let
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib)
-    concatStringsSep
-    maintainers
-    mapAttrs
-    mkMerge
-    removeSuffix
-    splitString
-    ;
+  inherit (pkgs) lib;
 
   tests = {
     default = {
@@ -72,7 +65,7 @@ let
     };
   };
 in
-mapAttrs (
+lib.mapAttrs (
   test: testConfig:
   (makeTest (
     let
@@ -109,13 +102,13 @@ mapAttrs (
               line
             else
               "${nodeName}.${line}"
-          ) (splitString "\n" (removeSuffix "\n" testConfig.calibreScript))
+          ) (lib.splitString "\n" (lib.removeSuffix "\n" testConfig.calibreScript))
         )}
         ${nodeName}.shutdown()
       '';
 
-      meta = with maintainers; {
-        maintainers = [ gaelreyrol ];
+      meta = {
+        maintainers = with lib.maintainers; [ gaelreyrol ];
       };
     }
   ))
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 868ea8be8c5c..951d4f49ba7e 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -5,8 +5,7 @@
 
 let
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) concatStringsSep maintainers mapAttrs mkMerge
-    removeSuffix replaceStrings singleton splitString makeBinPath;
+  inherit (pkgs) lib;
 
   /*
     * The attrset `exporterTests` contains one attribute
@@ -202,7 +201,7 @@ let
         enable = true;
         extraFlags = [ "--web.collectd-push-path /collectd" ];
       };
-      exporterTest = let postData = replaceStrings [ "\n" ] [ "" ] ''
+      exporterTest = let postData = lib.replaceStrings [ "\n" ] [ "" ] ''
         [{
           "values":[23],
           "dstypes":["gauge"],
@@ -1023,7 +1022,7 @@ let
               ignore_startup_parameters = "extra_float_digits";
             };
             databases = {
-              postgres = concatStringsSep " " [
+              postgres = lib.concatStringsSep " " [
                 "host=/run/postgresql"
                 "port=5432"
                 "auth_user=postgres"
@@ -1076,7 +1075,7 @@ let
             "listen" = "127.0.0.1:9000";
             "listen.allowed_clients" = "127.0.0.1";
           };
-          phpEnv."PATH" = makeBinPath [ pkgs.php ];
+          phpEnv."PATH" = lib.makeBinPath [ pkgs.php ];
         };
       };
       exporterTest = ''
@@ -1711,7 +1710,7 @@ let
 
     wireguard = let
       snakeoil = import ./wireguard/snakeoil-keys.nix;
-      publicKeyWithoutNewlines = replaceStrings [ "\n" ] [ "" ] snakeoil.peer1.publicKey;
+      publicKeyWithoutNewlines = lib.replaceStrings [ "\n" ] [ "" ] snakeoil.peer1.publicKey;
     in
       {
         exporterConfig.enable = true;
@@ -1756,7 +1755,7 @@ let
     };
   };
 in
-mapAttrs
+lib.mapAttrs
   (exporter: testConfig: (makeTest (
     let
       nodeName = testConfig.nodeName or exporter;
@@ -1780,12 +1779,12 @@ mapAttrs
           ]
           then line
           else "${nodeName}.${line}"
-        ) (splitString "\n" (removeSuffix "\n" testConfig.exporterTest)))}
+        ) (lib.splitString "\n" (lib.removeSuffix "\n" testConfig.exporterTest)))}
         ${nodeName}.shutdown()
       '';
 
-      meta = with maintainers; {
-        maintainers = [ willibutz ];
+      meta = {
+        maintainers = with lib.maintainers; [ willibutz ];
       };
     }
   )))
diff --git a/nixos/tests/replace-dependencies/guest.nix b/nixos/tests/replace-dependencies/guest.nix
index 9158d3018d64..a3f21f2161ac 100644
--- a/nixos/tests/replace-dependencies/guest.nix
+++ b/nixos/tests/replace-dependencies/guest.nix
@@ -1,16 +1,10 @@
 # This needs to be run in a NixOS test, because Hydra cannot do IFD.
 let
   pkgs = import ../../.. { };
-  inherit (pkgs)
-    runCommand
-    writeShellScriptBin
-    replaceDependency
-    replaceDependencies
-    ;
-  inherit (pkgs.lib) escapeShellArg;
+  inherit (pkgs) lib;
   mkCheckOutput =
     name: test: output:
-    runCommand name { } ''
+    pkgs.runCommand name { } ''
       actualOutput="$(${lib.escapeShellArg "${test}/bin/test"})"
       if [ "$(${lib.escapeShellArg "${test}/bin/test"})" != ${lib.escapeShellArg output} ]; then
         echo >&2 "mismatched output: expected \""${lib.escapeShellArg output}"\", got \"$actualOutput\""
@@ -18,71 +12,71 @@ let
       fi
       touch "$out"
     '';
-  oldDependency = writeShellScriptBin "dependency" ''
+  oldDependency = pkgs.writeShellScriptBin "dependency" ''
     echo "got old dependency"
   '';
   oldDependency-ca = oldDependency.overrideAttrs { __contentAddressed = true; };
-  newDependency = writeShellScriptBin "dependency" ''
+  newDependency = pkgs.writeShellScriptBin "dependency" ''
     echo "got new dependency"
   '';
   newDependency-ca = newDependency.overrideAttrs { __contentAddressed = true; };
-  basic = writeShellScriptBin "test" ''
+  basic = pkgs.writeShellScriptBin "test" ''
     ${oldDependency}/bin/dependency
   '';
-  basic-ca = writeShellScriptBin "test" ''
+  basic-ca = pkgs.writeShellScriptBin "test" ''
     ${oldDependency-ca}/bin/dependency
   '';
-  transitive = writeShellScriptBin "test" ''
+  transitive = pkgs.writeShellScriptBin "test" ''
     ${basic}/bin/test
   '';
-  weirdDependency = writeShellScriptBin "dependency" ''
+  weirdDependency = pkgs.writeShellScriptBin "dependency" ''
     echo "got weird dependency"
     ${basic}/bin/test
   '';
-  oldDependency1 = writeShellScriptBin "dependency1" ''
+  oldDependency1 = pkgs.writeShellScriptBin "dependency1" ''
     echo "got old dependency 1"
   '';
-  newDependency1 = writeShellScriptBin "dependency1" ''
+  newDependency1 = pkgs.writeShellScriptBin "dependency1" ''
     echo "got new dependency 1"
   '';
-  oldDependency2 = writeShellScriptBin "dependency2" ''
+  oldDependency2 = pkgs.writeShellScriptBin "dependency2" ''
     ${oldDependency1}/bin/dependency1
       echo "got old dependency 2"
   '';
-  newDependency2 = writeShellScriptBin "dependency2" ''
+  newDependency2 = pkgs.writeShellScriptBin "dependency2" ''
     ${oldDependency1}/bin/dependency1
       echo "got new dependency 2"
   '';
-  deep = writeShellScriptBin "test" ''
+  deep = pkgs.writeShellScriptBin "test" ''
     ${oldDependency2}/bin/dependency2
   '';
 in
 {
-  replacedependency-basic = mkCheckOutput "replacedependency-basic" (replaceDependency {
+  replacedependency-basic = mkCheckOutput "replacedependency-basic" (pkgs.replaceDependency {
     drv = basic;
     inherit oldDependency newDependency;
   }) "got new dependency";
 
-  replacedependency-basic-old-ca = mkCheckOutput "replacedependency-basic" (replaceDependency {
+  replacedependency-basic-old-ca = mkCheckOutput "replacedependency-basic" (pkgs.replaceDependency {
     drv = basic-ca;
     oldDependency = oldDependency-ca;
     inherit newDependency;
   }) "got new dependency";
 
-  replacedependency-basic-new-ca = mkCheckOutput "replacedependency-basic" (replaceDependency {
+  replacedependency-basic-new-ca = mkCheckOutput "replacedependency-basic" (pkgs.replaceDependency {
     drv = basic;
     inherit oldDependency;
     newDependency = newDependency-ca;
   }) "got new dependency";
 
-  replacedependency-transitive = mkCheckOutput "replacedependency-transitive" (replaceDependency {
+  replacedependency-transitive = mkCheckOutput "replacedependency-transitive" (pkgs.replaceDependency {
     drv = transitive;
     inherit oldDependency newDependency;
   }) "got new dependency";
 
   replacedependency-weird =
     mkCheckOutput "replacedependency-weird"
-      (replaceDependency {
+      (pkgs.replaceDependency {
         drv = basic;
         inherit oldDependency;
         newDependency = weirdDependency;
@@ -91,7 +85,7 @@ in
         got weird dependency
         got old dependency'';
 
-  replacedependencies-precedence = mkCheckOutput "replacedependencies-precedence" (replaceDependencies
+  replacedependencies-precedence = mkCheckOutput "replacedependencies-precedence" (pkgs.replaceDependencies
     {
       drv = basic;
       replacements = [ { inherit oldDependency newDependency; } ];
@@ -99,7 +93,7 @@ in
     }
   ) "got new dependency";
 
-  replacedependencies-self = mkCheckOutput "replacedependencies-self" (replaceDependencies {
+  replacedependencies-self = mkCheckOutput "replacedependencies-self" (pkgs.replaceDependencies {
     drv = basic;
     replacements = [
       {
@@ -111,7 +105,7 @@ in
 
   replacedependencies-deep-order1 =
     mkCheckOutput "replacedependencies-deep-order1"
-      (replaceDependencies {
+      (pkgs.replaceDependencies {
         drv = deep;
         replacements = [
           {
@@ -130,7 +124,7 @@ in
 
   replacedependencies-deep-order2 =
     mkCheckOutput "replacedependencies-deep-order2"
-      (replaceDependencies {
+      (pkgs.replaceDependencies {
         drv = deep;
         replacements = [
           {
diff --git a/nixos/tests/sudo-rs.nix b/nixos/tests/sudo-rs.nix
index f8b1e72905bd..b57ed18dd8a9 100644
--- a/nixos/tests/sudo-rs.nix
+++ b/nixos/tests/sudo-rs.nix
@@ -1,7 +1,6 @@
 # Some tests to ensure sudo is working properly.
-{ pkgs, ... }:
+{ ... }:
 let
-  inherit (pkgs.lib) mkIf lib.optionalString;
   password = "helloworld";
 in
 import ./make-test-python.nix (
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index d3b2f8c748d9..578ce68971b6 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -7,12 +7,7 @@
 }:
 
 let
-  inherit (pkgs.lib)
-    concatMapStrings
-    listToAttrs
-    lib.optionals
-    lib.optionalString
-    ;
+  inherit (pkgs) lib;
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
 
   hello32 = "${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe";
@@ -35,7 +30,7 @@ let
 
       testScript = ''
         machine.wait_for_unit("multi-user.target")
-        ${concatMapStrings (
+        ${lib.concatMapStrings (
           exe:
           ''
             greeting = machine.succeed(
@@ -64,7 +59,7 @@ let
   ];
 
 in
-listToAttrs (
+lib.listToAttrs (
   map (makeWineTest "winePackages" [ hello32 ]) variants
   ++ lib.optionals pkgs.stdenv.hostPlatform.is64bit (
     map
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 69fb0b9524ae..5fd7657f89da 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -38,6 +38,7 @@ let
     mapTestOnCross
     pkgsForCross
     unix
+    lib
     ;
 
   inherit (release-lib.lib)
@@ -46,7 +47,6 @@ let
     elem
     getAttrFromPath
     isDerivation
-    maintainers
     mapAttrsRecursive
     mapAttrsRecursiveCond
     recursiveUpdate
