From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] nixos/services.changedetection-io: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:22 +0000
Message-ID: <369234.patch.2d398a8ee29b@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/2d398a8ee29b8325f77eb8e86b061eefb66914e8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/changedetection-io.nix  | 67 +++++++++----------
 1 file changed, 32 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index c4866839a97f..d9ce823d062d 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -4,54 +4,51 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.changedetection-io;
 in
 {
   options.services.changedetection-io = {
-    enable = mkEnableOption "changedetection-io";
+    enable = lib.mkEnableOption "changedetection-io";
 
-    user = mkOption {
+    user = lib.mkOption {
       default = "changedetection-io";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         User account under which changedetection-io runs.
       '';
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       default = "changedetection-io";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Group account under which changedetection-io runs.
       '';
     };
 
-    listenAddress = mkOption {
-      type = types.str;
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = "Address the server will listen on.";
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 5000;
       description = "Port the server will listen on.";
     };
 
-    datastorePath = mkOption {
-      type = types.str;
+    datastorePath = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/changedetection-io";
       description = ''
         The directory used to store all data for changedetection-io.
       '';
     };
 
-    baseURL = mkOption {
-      type = types.nullOr types.str;
+    baseURL = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "https://changedetection-io.example";
       description = ''
@@ -59,8 +56,8 @@ in
       '';
     };
 
-    behindProxy = mkOption {
-      type = types.bool;
+    behindProxy = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Enable this option when changedetection-io runs behind a reverse proxy, so that it trusts X-* headers.
@@ -68,8 +65,8 @@ in
       '';
     };
 
-    environmentFile = mkOption {
-      type = types.nullOr types.path;
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/run/secrets/changedetection-io.env";
       description = ''
@@ -83,8 +80,8 @@ in
       '';
     };
 
-    webDriverSupport = mkOption {
-      type = types.bool;
+    webDriverSupport = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Enable support for fetching web pages using WebDriver and Chromium.
@@ -97,8 +94,8 @@ in
       '';
     };
 
-    playwrightSupport = mkOption {
-      type = types.bool;
+    playwrightSupport = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Enable support for fetching web pages using playwright and Chromium.
@@ -111,8 +108,8 @@ in
       '';
     };
 
-    chromePort = mkOption {
-      type = types.port;
+    chromePort = lib.mkOption {
+      type = lib.types.port;
       default = 4444;
       description = ''
         A free port on which webDriverSupport or playwrightSupport listen on localhost.
@@ -120,7 +117,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = !((cfg.webDriverSupport == true) && (cfg.playwrightSupport == true));
@@ -139,8 +136,8 @@ in
           serviceConfig = {
             User = cfg.user;
             Group = cfg.group;
-            StateDirectory = mkIf defaultStateDir "changedetection-io";
-            StateDirectoryMode = mkIf defaultStateDir "0750";
+            StateDirectory = lib.mkIf defaultStateDir "changedetection-io";
+            StateDirectoryMode = lib.mkIf defaultStateDir "0750";
             WorkingDirectory = cfg.datastorePath;
             Environment =
               [ "HIDE_REFERER=true" ]
@@ -148,7 +145,7 @@ in
               ++ lib.optional cfg.behindProxy "USE_X_SETTINGS=1"
               ++ lib.optional cfg.webDriverSupport "WEBDRIVER_URL=http://127.0.0.1:${toString cfg.chromePort}/wd/hub"
               ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&--disable-web-security=true";
-            EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+            EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
             ExecStart = ''
               ${pkgs.changedetection-io}/bin/changedetection.py \
                 -h ${cfg.listenAddress} -p ${toString cfg.port} -d ${cfg.datastorePath}
@@ -158,27 +155,27 @@ in
             Restart = "on-failure";
           };
         };
-        tmpfiles.rules = mkIf (!defaultStateDir) [
+        tmpfiles.rules = lib.mkIf (!defaultStateDir) [
           "d ${cfg.datastorePath} 0750 ${cfg.user} ${cfg.group} - -"
         ];
       };
 
     users = {
-      users = optionalAttrs (cfg.user == "changedetection-io") {
+      users = lib.optionalAttrs (cfg.user == "changedetection-io") {
         "changedetection-io" = {
           isSystemUser = true;
           group = "changedetection-io";
         };
       };
 
-      groups = optionalAttrs (cfg.group == "changedetection-io") {
+      groups = lib.optionalAttrs (cfg.group == "changedetection-io") {
         "changedetection-io" = { };
       };
     };
 
     virtualisation = {
       oci-containers.containers = lib.mkMerge [
-        (mkIf cfg.webDriverSupport {
+        (lib.mkIf cfg.webDriverSupport {
           changedetection-io-webdriver = {
             image = "selenium/standalone-chrome";
             environment = {
@@ -197,7 +194,7 @@ in
           };
         })
 
-        (mkIf cfg.playwrightSupport {
+        (lib.mkIf cfg.playwrightSupport {
           changedetection-io-playwright = {
             image = "browserless/chrome";
             environment = {
