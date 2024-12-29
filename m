From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/47] nixos/services.jitsi-meet: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:43 +0000
Message-ID: <369234.patch.591f54b58f6b@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/591f54b58f6b5f85071c5a049dd3736c36c9a170
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  | 145 +++++++++---------
 1 file changed, 71 insertions(+), 74 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index aecddd814d9a..16e177575957 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.jitsi-meet;
 
@@ -29,7 +26,7 @@ let
         echo "var ${varName} = "
         ${pkgs.jq}/bin/jq -s '.[0] * .[1]' default.json ${userJson}
         echo ";"
-        echo ${escapeShellArg appendExtra}
+        echo ${lib.escapeShellArg appendExtra}
       ) > $out
     '');
 
@@ -52,10 +49,10 @@ let
   };
 in
 {
-  options.services.jitsi-meet = with types; {
-    enable = mkEnableOption "Jitsi Meet - Secure, Simple and Scalable Video Conferences";
+  options.services.jitsi-meet = with lib.types; {
+    enable = lib.mkEnableOption "Jitsi Meet - Secure, Simple and Scalable Video Conferences";
 
-    hostName = mkOption {
+    hostName = lib.mkOption {
       type = str;
       example = "meet.example.org";
       description = ''
@@ -63,10 +60,10 @@ in
       '';
     };
 
-    config = mkOption {
+    config = lib.mkOption {
       type = attrs;
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           enableWelcomePage = false;
           defaultLang = "fi";
@@ -80,7 +77,7 @@ in
       '';
     };
 
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       type = lines;
       default = "";
       description = ''
@@ -90,10 +87,10 @@ in
       '';
     };
 
-    interfaceConfig = mkOption {
+    interfaceConfig = lib.mkOption {
       type = attrs;
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           SHOW_JITSI_WATERMARK = false;
           SHOW_WATERMARK_FOR_GUESTS = false;
@@ -108,7 +105,7 @@ in
     };
 
     videobridge = {
-      enable = mkOption {
+      enable = lib.mkOption {
         type = bool;
         default = true;
         description = ''
@@ -118,7 +115,7 @@ in
         '';
       };
 
-      passwordFile = mkOption {
+      passwordFile = lib.mkOption {
         type = nullOr str;
         default = null;
         example = "/run/keys/videobridge";
@@ -131,7 +128,7 @@ in
       };
     };
 
-    jicofo.enable = mkOption {
+    jicofo.enable = lib.mkOption {
       type = bool;
       default = true;
       description = ''
@@ -141,7 +138,7 @@ in
       '';
     };
 
-    jibri.enable = mkOption {
+    jibri.enable = lib.mkOption {
       type = bool;
       default = false;
       description = ''
@@ -152,7 +149,7 @@ in
       '';
     };
 
-    jigasi.enable = mkOption {
+    jigasi.enable = lib.mkOption {
       type = bool;
       default = false;
       description = ''
@@ -162,7 +159,7 @@ in
       '';
     };
 
-    nginx.enable = mkOption {
+    nginx.enable = lib.mkOption {
       type = bool;
       default = true;
       description = ''
@@ -176,9 +173,9 @@ in
       '';
     };
 
-    caddy.enable = mkEnableOption "caddy reverse proxy to expose jitsi-meet";
+    caddy.enable = lib.mkEnableOption "caddy reverse proxy to expose jitsi-meet";
 
-    prosody.enable = mkOption {
+    prosody.enable = lib.mkOption {
       type = bool;
       default = true;
       example = false;
@@ -187,7 +184,7 @@ in
         off if you want to configure it manually.
       '';
     };
-    prosody.lockdown = mkOption {
+    prosody.lockdown = lib.mkOption {
       type = bool;
       default = false;
       example = true;
@@ -202,16 +199,16 @@ in
       '';
     };
 
-    excalidraw.enable = mkEnableOption "Excalidraw collaboration backend for Jitsi";
-    excalidraw.port = mkOption {
+    excalidraw.enable = lib.mkEnableOption "Excalidraw collaboration backend for Jitsi";
+    excalidraw.port = lib.mkOption {
       type = types.port;
       default = 3002;
       description = ''The port which the Excalidraw backend for Jitsi should listen to.'';
     };
 
     secureDomain = {
-      enable = mkEnableOption "Authenticated room creation";
-      authentication = mkOption {
+      enable = lib.mkEnableOption "Authenticated room creation";
+      authentication = lib.mkOption {
         type = types.str;
         default = "internal_hashed";
         description = ''The authentication type to be used by jitsi'';
@@ -219,23 +216,23 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.prosody = mkIf cfg.prosody.enable {
-      enable = mkDefault true;
-      xmppComplianceSuite = mkDefault false;
+  config = lib.mkIf cfg.enable {
+    services.prosody = lib.mkIf cfg.prosody.enable {
+      enable = lib.mkDefault true;
+      xmppComplianceSuite = lib.mkDefault false;
       modules = {
-        admin_adhoc = mkDefault false;
-        bosh = mkDefault true;
-        ping = mkDefault true;
-        roster = mkDefault true;
-        saslauth = mkDefault true;
-        smacks = mkDefault true;
-        tls = mkDefault true;
-        websocket = mkDefault true;
-        proxy65 = mkIf cfg.prosody.lockdown (mkDefault false);
+        admin_adhoc = lib.mkDefault false;
+        bosh = lib.mkDefault true;
+        ping = lib.mkDefault true;
+        roster = lib.mkDefault true;
+        saslauth = lib.mkDefault true;
+        smacks = lib.mkDefault true;
+        tls = lib.mkDefault true;
+        websocket = lib.mkDefault true;
+        proxy65 = lib.mkIf cfg.prosody.lockdown (lib.mkDefault false);
       };
-      httpInterfaces = mkIf cfg.prosody.lockdown (mkDefault [ "127.0.0.1" ]);
-      httpsPorts = mkIf cfg.prosody.lockdown (mkDefault [ ]);
+      httpInterfaces = lib.mkIf cfg.prosody.lockdown (lib.mkDefault [ "127.0.0.1" ]);
+      httpsPorts = lib.mkIf cfg.prosody.lockdown (lib.mkDefault [ ]);
       muc = [
         {
           domain = "conference.${cfg.hostName}";
@@ -301,7 +298,7 @@ in
       ];
       extraPluginPaths = [ "${pkgs.jitsi-meet-prosody}/share/prosody-plugins" ];
       extraConfig = lib.mkMerge [
-        (mkAfter ''
+        (lib.mkAfter ''
           Component "focus.${cfg.hostName}" "client_proxy"
             target_address = "focus@auth.${cfg.hostName}"
 
@@ -324,7 +321,7 @@ in
             muc_component = "conference.${cfg.hostName}"
             breakout_rooms_component = "breakout.${cfg.hostName}"
         '')
-        (mkBefore (
+        (lib.mkBefore (
           ''
             muc_mapper_domain_base = "${cfg.hostName}"
 
@@ -336,7 +333,7 @@ in
               "jvb@auth.${cfg.hostName}"
             }
           ''
-          + optionalString cfg.prosody.lockdown ''
+          + lib.optionalString cfg.prosody.lockdown ''
             c2s_interfaces = { "127.0.0.1" };
             modules_disabled = { "s2s" };
           ''
@@ -400,7 +397,7 @@ in
         '';
       };
     };
-    systemd.services.prosody = mkIf cfg.prosody.enable {
+    systemd.services.prosody = lib.mkIf cfg.prosody.enable {
       preStart =
         let
           videobridgeSecret =
@@ -416,7 +413,7 @@ in
           ${config.services.prosody.package}/bin/prosodyctl register jibri auth.${cfg.hostName} "$(cat /var/lib/jitsi-meet/jibri-auth-secret)"
           ${config.services.prosody.package}/bin/prosodyctl register recorder recorder.${cfg.hostName} "$(cat /var/lib/jitsi-meet/jibri-recorder-secret)"
         ''
-        + optionalString cfg.jigasi.enable ''
+        + lib.optionalString cfg.jigasi.enable ''
           ${config.services.prosody.package}/bin/prosodyctl register jigasi auth.${cfg.hostName} "$(cat /var/lib/jitsi-meet/jigasi-user-secret)"
         '';
 
@@ -439,8 +436,8 @@ in
           "jicofo.service"
           "jitsi-videobridge2.service"
         ]
-        ++ (optional cfg.prosody.enable "prosody.service")
-        ++ (optional cfg.jigasi.enable "jigasi.service");
+        ++ (lib.optional cfg.prosody.enable "prosody.service")
+        ++ (lib.optional cfg.jigasi.enable "jigasi.service");
       serviceConfig = {
         Type = "oneshot";
         UMask = "027";
@@ -458,14 +455,14 @@ in
               "jibri-auth-secret"
               "jibri-recorder-secret"
             ]
-            ++ (optionals cfg.jigasi.enable [
+            ++ (lib.optionals cfg.jigasi.enable [
               "jigasi-user-secret"
               "jigasi-component-secret"
             ])
-            ++ (optional (cfg.videobridge.passwordFile == null) "videobridge-secret");
+            ++ (lib.optional (cfg.videobridge.passwordFile == null) "videobridge-secret");
         in
         ''
-          ${concatMapStringsSep "\n" (s: ''
+          ${lib.concatMapStringsSep "\n" (s: ''
             if [ ! -f ${s} ]; then
               tr -dc a-zA-Z0-9 </dev/urandom | head -c 64 > ${s}
             fi
@@ -475,10 +472,10 @@ in
           echo "JICOFO_COMPONENT_SECRET=$(cat jicofo-component-secret)" > secrets-env
           echo "JIGASI_COMPONENT_SECRET=$(cat jigasi-component-secret)" >> secrets-env
         ''
-        + optionalString cfg.prosody.enable ''
+        + lib.optionalString cfg.prosody.enable ''
           # generate self-signed certificates
           if [ ! -f /var/lib/jitsi-meet/jitsi-meet.crt ]; then
-            ${getBin pkgs.openssl}/bin/openssl req \
+            ${lib.getBin pkgs.openssl}/bin/openssl req \
               -x509 \
               -newkey rsa:4096 \
               -keyout /var/lib/jitsi-meet/jitsi-meet.key \
@@ -491,7 +488,7 @@ in
         '';
     };
 
-    systemd.services.jitsi-excalidraw = mkIf cfg.excalidraw.enable {
+    systemd.services.jitsi-excalidraw = lib.mkIf cfg.excalidraw.enable {
       description = "Excalidraw collaboration backend for Jitsi";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
@@ -533,11 +530,11 @@ in
       };
     };
 
-    services.nginx = mkIf cfg.nginx.enable {
-      enable = mkDefault true;
+    services.nginx = lib.mkIf cfg.nginx.enable {
+      enable = lib.mkDefault true;
       virtualHosts.${cfg.hostName} = {
-        enableACME = mkDefault true;
-        forceSSL = mkDefault true;
+        enableACME = lib.mkDefault true;
+        forceSSL = lib.mkDefault true;
         root = pkgs.jitsi-meet;
         extraConfig = ''
           ssi on;
@@ -558,7 +555,7 @@ in
             proxy_set_header Host $host;
           '';
         };
-        locations."=/external_api.js" = mkDefault {
+        locations."=/external_api.js" = lib.mkDefault {
           alias = "${pkgs.jitsi-meet}/libs/external_api.min.js";
         };
         locations."=/_api/room-info" = {
@@ -568,25 +565,25 @@ in
             proxy_set_header Host $host;
           '';
         };
-        locations."=/config.js" = mkDefault {
+        locations."=/config.js" = lib.mkDefault {
           alias =
-            overrideJs "${pkgs.jitsi-meet}/config.js" "config" (recursiveUpdate defaultCfg cfg.config)
+            overrideJs "${pkgs.jitsi-meet}/config.js" "config" (lib.recursiveUpdate defaultCfg cfg.config)
               cfg.extraConfig;
         };
-        locations."=/interface_config.js" = mkDefault {
+        locations."=/interface_config.js" = lib.mkDefault {
           alias =
             overrideJs "${pkgs.jitsi-meet}/interface_config.js" "interfaceConfig" cfg.interfaceConfig
               "";
         };
-        locations."/socket.io/" = mkIf cfg.excalidraw.enable {
+        locations."/socket.io/" = lib.mkIf cfg.excalidraw.enable {
           proxyPass = "http://127.0.0.1:${toString cfg.excalidraw.port}";
           proxyWebsockets = true;
         };
       };
     };
 
-    services.caddy = mkIf cfg.caddy.enable {
-      enable = mkDefault true;
+    services.caddy = lib.mkIf cfg.caddy.enable {
+      enable = lib.mkDefault true;
       virtualHosts.${cfg.hostName} = {
         extraConfig =
           let
@@ -599,7 +596,7 @@ in
               rm interface_config.js
               cp -R . $out
               cp ${
-                overrideJs "${pkgs.jitsi-meet}/config.js" "config" (recursiveUpdate defaultCfg cfg.config)
+                overrideJs "${pkgs.jitsi-meet}/config.js" "config" (lib.recursiveUpdate defaultCfg cfg.config)
                   cfg.extraConfig
               } $out/config.js
               cp ${
@@ -608,7 +605,7 @@ in
               cp ./libs/external_api.min.js $out/external_api.js
             '';
           in
-          (optionalString cfg.excalidraw.enable ''
+          (lib.optionalString cfg.excalidraw.enable ''
             handle /socket.io/ {
               reverse_proxy 127.0.0.1:${toString cfg.excalidraw.port}
             }
@@ -633,20 +630,20 @@ in
     };
 
     services.jitsi-meet.config =
-      recursiveUpdate
-        (mkIf cfg.excalidraw.enable {
+      lib.recursiveUpdate
+        (lib.mkIf cfg.excalidraw.enable {
           whiteboard = {
             enabled = true;
             collabServerBaseUrl = "https://${cfg.hostName}";
           };
         })
         (
-          mkIf cfg.secureDomain.enable {
+          lib.mkIf cfg.secureDomain.enable {
             hosts.anonymousdomain = "guest.${cfg.hostName}";
           }
         );
 
-    services.jitsi-videobridge = mkIf cfg.videobridge.enable {
+    services.jitsi-videobridge = lib.mkIf cfg.videobridge.enable {
       enable = true;
       xmppConfigs."localhost" = {
         userName = "jvb";
@@ -657,7 +654,7 @@ in
       };
     };
 
-    services.jicofo = mkIf cfg.jicofo.enable {
+    services.jicofo = lib.mkIf cfg.jicofo.enable {
       enable = true;
       xmppHost = "localhost";
       xmppDomain = cfg.hostName;
@@ -666,7 +663,7 @@ in
       userPasswordFile = "/var/lib/jitsi-meet/jicofo-user-secret";
       componentPasswordFile = "/var/lib/jitsi-meet/jicofo-component-secret";
       bridgeMuc = "jvbbrewery@internal.auth.${cfg.hostName}";
-      config = mkMerge [
+      config = lib.mkMerge [
         {
           jicofo.xmpp.service.disable-certificate-verification = true;
           jicofo.xmpp.client.disable-certificate-verification = true;
@@ -690,7 +687,7 @@ in
       ];
     };
 
-    services.jibri = mkIf cfg.jibri.enable {
+    services.jibri = lib.mkIf cfg.jibri.enable {
       enable = true;
 
       xmppEnvironments."jitsi-meet" = {
@@ -721,7 +718,7 @@ in
       };
     };
 
-    services.jigasi = mkIf cfg.jigasi.enable {
+    services.jigasi = lib.mkIf cfg.jigasi.enable {
       enable = true;
       xmppHost = "localhost";
       xmppDomain = cfg.hostName;
