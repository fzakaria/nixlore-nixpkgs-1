From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/56] nixos/networking.wireless: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:52 +0000
Message-ID: <337780.patch.e836261614ce@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/e836261614ce3d66df05b9d6bd3c319f3fe0ca20
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wpa_supplicant.nix    | 155 +++++++++---------
 1 file changed, 76 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 536aebe4931c..f7eca9c0eda5 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -6,9 +6,6 @@
   utils,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.networking.wireless;
   opt = options.networking.wireless;
@@ -20,8 +17,8 @@ let
   hasMixedWPA =
     opts:
     let
-      hasWPA3 = !mutuallyExclusive opts.authProtocols wpa3Protocols;
-      others = subtractLists wpa3Protocols opts.authProtocols;
+      hasWPA3 = !lib.mutuallyExclusive opts.authProtocols wpa3Protocols;
+      others = lib.subtractLists wpa3Protocols opts.authProtocols;
     in
     hasWPA3 && others != [ ];
 
@@ -29,37 +26,37 @@ let
   increaseWPA3Priority =
     opts:
     opts
-    // optionalAttrs (hasMixedWPA opts) {
+    // lib.optionalAttrs (hasMixedWPA opts) {
       priority = if opts.priority == null then 1 else opts.priority + 1;
     };
 
   # Creates a WPA2 fallback network
-  mkWPA2Fallback = opts: opts // { authProtocols = subtractLists wpa3Protocols opts.authProtocols; };
+  mkWPA2Fallback = opts: opts // { authProtocols = lib.subtractLists wpa3Protocols opts.authProtocols; };
 
   # Networks attrset as a list
-  networkList = mapAttrsToList (ssid: opts: opts // { inherit ssid; }) cfg.networks;
+  networkList = lib.mapAttrsToList (ssid: opts: opts // { inherit ssid; }) cfg.networks;
 
   # List of all networks (normal + generated fallbacks)
   allNetworks =
     if cfg.fallbackToWPA2 then
-      map increaseWPA3Priority networkList ++ map mkWPA2Fallback (filter hasMixedWPA networkList)
+      map increaseWPA3Priority networkList ++ map mkWPA2Fallback (lib.filter hasMixedWPA networkList)
     else
       networkList;
 
   # Content of wpa_supplicant.conf
-  generatedConfig = concatStringsSep "\n" (
+  generatedConfig = lib.concatStringsSep "\n" (
     (map mkNetwork allNetworks)
-    ++ optional cfg.userControlled.enable (
-      concatStringsSep "\n" [
+    ++ lib.optional cfg.userControlled.enable (
+      lib.concatStringsSep "\n" [
         "ctrl_interface=/run/wpa_supplicant"
         "ctrl_interface_group=${cfg.userControlled.group}"
         "update_config=1"
       ]
     )
     ++ [ "pmf=1" ]
-    ++ optional (cfg.secretsFile != null) "ext_password_backend=file:${cfg.secretsFile}"
-    ++ optional cfg.scanOnLowSignal ''bgscan="simple:30:-70:3600"''
-    ++ optional (cfg.extraConfig != "") cfg.extraConfig
+    ++ lib.optional (cfg.secretsFile != null) "ext_password_backend=file:${cfg.secretsFile}"
+    ++ lib.optional cfg.scanOnLowSignal ''bgscan="simple:30:-70:3600"''
+    ++ lib.optional (cfg.extraConfig != "") cfg.extraConfig
   );
 
   configIsGenerated = with cfg; networks != { } || extraConfig != "" || userControlled.enable;
@@ -85,20 +82,20 @@ let
           "ssid=${quote opts.ssid}"
           (
             if pskString != null || opts.auth != null then
-              "key_mgmt=${concatStringsSep " " opts.authProtocols}"
+              "key_mgmt=${lib.concatStringsSep " " opts.authProtocols}"
             else
               "key_mgmt=NONE"
           )
         ]
-        ++ optional opts.hidden "scan_ssid=1"
-        ++ optional (pskString != null) "psk=${pskString}"
-        ++ optionals (opts.auth != null) (filter (x: x != "") (splitString "\n" opts.auth))
-        ++ optional (opts.priority != null) "priority=${toString opts.priority}"
-        ++ optional (opts.extraConfig != "") opts.extraConfig;
+        ++ lib.optional opts.hidden "scan_ssid=1"
+        ++ lib.optional (pskString != null) "psk=${pskString}"
+        ++ lib.optionals (opts.auth != null) (lib.filter (x: x != "") (lib.splitString "\n" opts.auth))
+        ++ lib.optional (opts.priority != null) "priority=${toString opts.priority}"
+        ++ lib.optional (opts.extraConfig != "") opts.extraConfig;
     in
     ''
       network={
-      ${concatMapStringsSep "\n" indent options}
+      ${lib.concatMapStringsSep "\n" indent options}
       }
     '';
 
@@ -106,7 +103,7 @@ let
   mkUnit =
     iface:
     let
-      deviceUnit = optional (
+      deviceUnit = lib.optional (
         iface != null
       ) "sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device";
       configStr =
@@ -116,7 +113,7 @@ let
           "-c ${configFile}";
     in
     {
-      description = "WPA Supplicant instance" + optionalString (iface != null) " for interface ${iface}";
+      description = "WPA Supplicant instance" + lib.optionalString (iface != null) " for interface ${iface}";
 
       after = deviceUnit;
       before = [ "network.target" ];
@@ -134,18 +131,18 @@ let
       serviceConfig.RuntimeDirectoryMode = "700";
 
       script = ''
-        ${optionalString (configIsGenerated && !cfg.allowAuxiliaryImperativeNetworks) ''
+        ${lib.optionalString (configIsGenerated && !cfg.allowAuxiliaryImperativeNetworks) ''
           if [ -f /etc/wpa_supplicant.conf ]; then
             echo >&2 "<3>/etc/wpa_supplicant.conf present but ignored. Generated ${configFile} is used instead."
           fi
         ''}
 
         # ensure wpa_supplicant.conf exists, or the daemon will fail to start
-        ${optionalString cfg.allowAuxiliaryImperativeNetworks ''
+        ${lib.optionalString cfg.allowAuxiliaryImperativeNetworks ''
           touch /etc/wpa_supplicant.conf
         ''}
 
-        iface_args="-s ${optionalString cfg.dbusControlled "-u"} -D${cfg.driver} ${configStr}"
+        iface_args="-s ${lib.optionalString cfg.dbusControlled "-u"} -D${cfg.driver} ${configStr}"
 
         ${
           if iface == null then
@@ -188,10 +185,10 @@ in
 {
   options = {
     networking.wireless = {
-      enable = mkEnableOption "wpa_supplicant";
+      enable = lib.mkEnableOption "wpa_supplicant";
 
-      interfaces = mkOption {
-        type = types.listOf types.str;
+      interfaces = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
           "wlan0"
@@ -207,14 +204,14 @@ in
         '';
       };
 
-      driver = mkOption {
-        type = types.str;
+      driver = lib.mkOption {
+        type = lib.types.str;
         default = "nl80211,wext";
         description = "Force a specific wpa_supplicant driver.";
       };
 
       allowAuxiliaryImperativeNetworks =
-        mkEnableOption "support for imperative & declarative networks"
+        lib.mkEnableOption "support for imperative & declarative networks"
         // {
           description = ''
             Whether to allow configuring networks "imperatively" (e.g. via
@@ -225,8 +222,8 @@ in
           '';
         };
 
-      scanOnLowSignal = mkOption {
-        type = types.bool;
+      scanOnLowSignal = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to periodically scan for (better) networks when the signal of
@@ -235,8 +232,8 @@ in
         '';
       };
 
-      fallbackToWPA2 = mkOption {
-        type = types.bool;
+      fallbackToWPA2 = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to fall back to WPA2 authentication protocols if WPA3 failed.
@@ -247,8 +244,8 @@ in
         '';
       };
 
-      secretsFile = mkOption {
-        type = types.nullOr types.path;
+      secretsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/run/secrets/wireless.conf";
         description = ''
@@ -281,12 +278,12 @@ in
         '';
       };
 
-      networks = mkOption {
-        type = types.attrsOf (
-          types.submodule {
+      networks = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule {
             options = {
-              psk = mkOption {
-                type = types.nullOr (types.strMatching "[[:print:]]{8,63}");
+              psk = lib.mkOption {
+                type = lib.types.nullOr (lib.types.strMatching "[[:print:]]{8,63}");
                 default = null;
                 description = ''
                   The network's pre-shared key in plaintext defaulting
@@ -304,8 +301,8 @@ in
                 '';
               };
 
-              pskRaw = mkOption {
-                type = types.nullOr (types.strMatching "([[:xdigit:]]{64})|(ext:[^=]+)");
+              pskRaw = lib.mkOption {
+                type = lib.types.nullOr (lib.types.strMatching "([[:xdigit:]]{64})|(ext:[^=]+)");
                 default = null;
                 example = "ext:name_of_the_secret_here";
                 description = ''
@@ -330,7 +327,7 @@ in
                 '';
               };
 
-              authProtocols = mkOption {
+              authProtocols = lib.mkOption {
                 default = [
                   # WPA2 and WPA3
                   "WPA-PSK"
@@ -347,8 +344,8 @@ in
                 #   /^#$/{ run=0 }
                 #   /^# [A-Z0-9-]{2,}/{ if(run){printf("\"%s\"\n", $2)} }
                 # ' /run/current-system/sw/share/doc/wpa_supplicant/wpa_supplicant.conf.example
-                type = types.listOf (
-                  types.enum [
+                type = lib.types.listOf (
+                  lib.types.enum [
                     "WPA-PSK"
                     "WPA-EAP"
                     "IEEE8021X"
@@ -378,8 +375,8 @@ in
                 '';
               };
 
-              auth = mkOption {
-                type = types.nullOr types.str;
+              auth = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
                 default = null;
                 example = ''
                   eap=PEAP
@@ -403,13 +400,13 @@ in
                 '';
               };
 
-              hidden = mkOption {
-                type = types.bool;
+              hidden = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = ''
                   Set this to `true` if the SSID of the network is hidden.
                 '';
-                example = literalExpression ''
+                example = lib.literalExpression ''
                   { echelon = {
                       hidden = true;
                       psk = "abcdefgh";
@@ -418,8 +415,8 @@ in
                 '';
               };
 
-              priority = mkOption {
-                type = types.nullOr types.int;
+              priority = lib.mkOption {
+                type = lib.types.nullOr lib.types.int;
                 default = null;
                 description = ''
                   By default, all networks will get same priority group (0). If
@@ -433,8 +430,8 @@ in
                 '';
               };
 
-              extraConfig = mkOption {
-                type = types.str;
+              extraConfig = lib.mkOption {
+                type = lib.types.str;
                 default = "";
                 example = ''
                   bssid_blacklist=02:11:22:33:44:55 02:22:aa:44:55:66
@@ -455,7 +452,7 @@ in
           /etc/wpa_supplicant.conf as the configuration file.
         '';
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           { echelon = {                   # SSID with no spaces or special characters
               psk = "abcdefgh";           # (password will be written to /nix/store!)
             };
@@ -474,8 +471,8 @@ in
       };
 
       userControlled = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Allow normal users to control wpa_supplicant through wpa_gui or wpa_cli.
@@ -488,26 +485,26 @@ in
           '';
         };
 
-        group = mkOption {
-          type = types.str;
+        group = lib.mkOption {
+          type = lib.types.str;
           default = "wheel";
           example = "network";
           description = "Members of this group can control wpa_supplicant.";
         };
       };
 
-      dbusControlled = mkOption {
-        type = types.bool;
+      dbusControlled = lib.mkOption {
+        type = lib.types.bool;
         default = lib.length cfg.interfaces < 2;
-        defaultText = literalExpression "length config.${opt.interfaces} < 2";
+        defaultText = lib.literalExpression "length config.${opt.interfaces} < 2";
         description = ''
           Whether to enable the DBus control interface.
           This is only needed when using NetworkManager or connman.
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.str;
+      extraConfig = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = ''
           p2p_disabled=1
@@ -523,7 +520,7 @@ in
   };
 
   imports = [
-    (mkRemovedOptionModule [ "networking" "wireless" "environmentFile" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "wireless" "environmentFile" ] ''
       Secrets are now handled by the `networking.wireless.secretsFile` and
       `networking.wireless.networks.<name>.pskRaw` options.
       The change is motivated by a mechanism recently added by wpa_supplicant
@@ -546,9 +543,9 @@ in
     '')
   ];
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions =
-      flip mapAttrsToList cfg.networks (
+      lib.flip lib.mapAttrsToList cfg.networks (
         name: cfg: {
           assertion =
             with cfg;
@@ -562,7 +559,7 @@ in
       )
       ++ [
         {
-          assertion = length cfg.interfaces > 1 -> !cfg.dbusControlled;
+          assertion = lib.length cfg.interfaces > 1 -> !cfg.dbusControlled;
           message =
             let
               daemon =
@@ -572,14 +569,14 @@ in
                   "connman"
                 else
                   null;
-              n = toString (length cfg.interfaces);
+              n = toString (lib.length cfg.interfaces);
             in
             ''
               It's not possible to run multiple wpa_supplicant instances with DBus support.
               Note: you're seeing this error because `networking.wireless.interfaces` has
               ${n} entries, implying an equal number of wpa_supplicant instances.
             ''
-            + optionalString (daemon != null) ''
+            + lib.optionalString (daemon != null) ''
               You don't need to change `networking.wireless.interfaces` when using ${daemon}:
               in this case the interfaces will be configured automatically for you.
             '';
@@ -589,23 +586,23 @@ in
     hardware.wirelessRegulatoryDatabase = true;
 
     environment.systemPackages = [ pkgs.wpa_supplicant ];
-    services.dbus.packages = optional cfg.dbusControlled pkgs.wpa_supplicant;
+    services.dbus.packages = lib.optional cfg.dbusControlled pkgs.wpa_supplicant;
 
     systemd.services =
       if cfg.interfaces == [ ] then
         { wpa_supplicant = mkUnit null; }
       else
-        listToAttrs (map (i: nameValuePair "wpa_supplicant-${i}" (mkUnit i)) cfg.interfaces);
+        lib.listToAttrs (map (i: lib.nameValuePair "wpa_supplicant-${i}" (mkUnit i)) cfg.interfaces);
 
     # Restart wpa_supplicant after resuming from sleep
-    powerManagement.resumeCommands = concatStringsSep "\n" (
-      optional (cfg.interfaces == [ ]) "${systemctl} try-restart wpa_supplicant"
+    powerManagement.resumeCommands = lib.concatStringsSep "\n" (
+      lib.optional (cfg.interfaces == [ ]) "${systemctl} try-restart wpa_supplicant"
       ++ map (i: "${systemctl} try-restart wpa_supplicant-${i}") cfg.interfaces
     );
 
     # Restart wpa_supplicant when a wlan device appears or disappears. This is
     # only needed when an interface hasn't been specified by the user.
-    services.udev.extraRules = optionalString (cfg.interfaces == [ ]) ''
+    services.udev.extraRules = lib.optionalString (cfg.interfaces == [ ]) ''
       ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", \
       RUN+="${systemctl} try-restart wpa_supplicant.service"
     '';
