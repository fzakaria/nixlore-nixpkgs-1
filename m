From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] nixos/services.geoclue2: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:26 +0000
Message-ID: <335647.patch.e693f4b95392@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/e693f4b95392c31ac83624a8609d07cc490c9bc4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 96 ++++++++++----------
 1 file changed, 46 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 2e5de34bb76f..6d040b71bd91 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -1,37 +1,33 @@
 # GeoClue 2 daemon.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.geoclue2;
 
   defaultWhitelist = [ "gnome-shell" "io.elementary.desktop.agent-geoclue2" ];
 
-  appConfigModule = types.submodule ({ name, ... }: {
+  appConfigModule = lib.types.submodule ({ name, ... }: {
     options = {
-      desktopID = mkOption {
-        type = types.str;
+      desktopID = lib.mkOption {
+        type = lib.types.str;
         description = "Desktop ID of the application.";
       };
 
-      isAllowed = mkOption {
-        type = types.bool;
+      isAllowed = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Whether the application will be allowed access to location information.
         '';
       };
 
-      isSystem = mkOption {
-        type = types.bool;
+      isSystem = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Whether the application is a system component or not.
         '';
       };
 
-      users = mkOption {
-        type = types.listOf types.str;
+      users = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         description = ''
           List of UIDs of all users for which this application is allowed location
@@ -40,7 +36,7 @@ let
       };
     };
 
-    config.desktopID = mkDefault name;
+    config.desktopID = lib.mkDefault name;
   });
 
   appConfigToINICompatible = _: { desktopID, isAllowed, isSystem, users, ... }: {
@@ -48,7 +44,7 @@ let
     value = {
       allowed = isAllowed;
       system = isSystem;
-      users = concatStringsSep ";" users;
+      users = lib.concatStringsSep ";" users;
     };
   };
 
@@ -61,8 +57,8 @@ in
 
     services.geoclue2 = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable GeoClue 2 daemon, a DBus service
@@ -70,8 +66,8 @@ in
         '';
       };
 
-      enableDemoAgent = mkOption {
-        type = types.bool;
+      enableDemoAgent = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to use the GeoClue demo agent. This should be
@@ -80,48 +76,48 @@ in
         '';
       };
 
-      enableNmea = mkOption {
-        type = types.bool;
+      enableNmea = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to fetch location from NMEA sources on local network.
         '';
       };
 
-      enable3G = mkOption {
-        type = types.bool;
+      enable3G = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable 3G source.
         '';
       };
 
-      enableCDMA = mkOption {
-        type = types.bool;
+      enableCDMA = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable CDMA source.
         '';
       };
 
-      enableModemGPS = mkOption {
-        type = types.bool;
+      enableModemGPS = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable Modem-GPS source.
         '';
       };
 
-      enableWifi = mkOption {
-        type = types.bool;
+      enableWifi = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable WiFi source.
         '';
       };
 
-      geoProviderUrl = mkOption {
-        type = types.str;
+      geoProviderUrl = lib.mkOption {
+        type = lib.types.str;
         default = "https://location.services.mozilla.com/v1/geolocate?key=geoclue";
         example = "https://www.googleapis.com/geolocation/v1/geolocate?key=YOUR_KEY";
         description = ''
@@ -129,10 +125,10 @@ in
         '';
       };
 
-      package = mkOption {
-        type = types.package;
+      package = lib.mkOption {
+        type = lib.types.package;
         default = pkgs.geoclue2;
-        defaultText = literalExpression "pkgs.geoclue2";
+        defaultText = lib.literalExpression "pkgs.geoclue2";
         apply = pkg: pkg.override {
           # the demo agent isn't built by default, but we need it here
           withDemoAgent = cfg.enableDemoAgent;
@@ -140,24 +136,24 @@ in
         description = "The geoclue2 package to use";
       };
 
-      submitData = mkOption {
-        type = types.bool;
+      submitData = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to submit data to a GeoLocation Service.
         '';
       };
 
-      submissionUrl = mkOption {
-        type = types.str;
+      submissionUrl = lib.mkOption {
+        type = lib.types.str;
         default = "https://location.services.mozilla.com/v1/submit?key=geoclue";
         description = ''
           The url to submit data to a GeoLocation Service.
         '';
       };
 
-      submissionNick = mkOption {
-        type = types.str;
+      submissionNick = lib.mkOption {
+        type = lib.types.str;
         default = "geoclue";
         description = ''
           A nickname to submit network data with.
@@ -165,10 +161,10 @@ in
         '';
       };
 
-      appConfig = mkOption {
-        type = types.attrsOf appConfigModule;
+      appConfig = lib.mkOption {
+        type = lib.types.attrsOf appConfigModule;
         default = {};
-        example = literalExpression ''
+        example = lib.literalExpression ''
           "com.github.app" = {
             isAllowed = true;
             isSystem = true;
@@ -186,7 +182,7 @@ in
 
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ cfg.package ];
 
@@ -219,7 +215,7 @@ in
 
     # this needs to run as a user service, since it's associated with the
     # user who is making the requests
-    systemd.user.services = mkIf cfg.enableDemoAgent {
+    systemd.user.services = lib.mkIf cfg.enableDemoAgent {
       geoclue-agent = {
         description = "Geoclue agent";
         # this should really be `partOf = [ "geoclue.service" ]`, but
@@ -249,10 +245,10 @@ in
     };
 
     environment.etc."geoclue/geoclue.conf".text =
-      generators.toINI {} ({
+      lib.generators.toINI {} ({
         agent = {
-          whitelist = concatStringsSep ";"
-            (optional cfg.enableDemoAgent "geoclue-demo-agent" ++ defaultWhitelist);
+          whitelist = lib.concatStringsSep ";"
+            (lib.optional cfg.enableDemoAgent "geoclue-demo-agent" ++ defaultWhitelist);
         };
         network-nmea = {
           enable = cfg.enableNmea;
@@ -269,11 +265,11 @@ in
         wifi = {
           enable = cfg.enableWifi;
           url = cfg.geoProviderUrl;
-          submit-data = boolToString cfg.submitData;
+          submit-data = lib.boolToString cfg.submitData;
           submission-url = cfg.submissionUrl;
           submission-nick = cfg.submissionNick;
         };
-      } // mapAttrs' appConfigToINICompatible cfg.appConfig);
+      } // lib.mapAttrs' appConfigToINICompatible cfg.appConfig);
   };
 
   meta = with lib; {
