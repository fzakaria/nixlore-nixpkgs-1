From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nixos/services.cloudflared: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:35 +0000
Message-ID: <335631.patch.5506afac27c5@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/5506afac27c5cf8c7e5084bdfbcb3ea5def613ed
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 133 +++++++++---------
 1 file changed, 65 insertions(+), 68 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index c0d1012ffb80..c328d1de43c6 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -1,13 +1,10 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.cloudflared;
 
   originRequest = {
-    connectTimeout = mkOption {
-      type = with types; nullOr str;
+    connectTimeout = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "30s";
       description = ''
@@ -15,8 +12,8 @@ let
       '';
     };
 
-    tlsTimeout = mkOption {
-      type = with types; nullOr str;
+    tlsTimeout = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "10s";
       description = ''
@@ -24,8 +21,8 @@ let
       '';
     };
 
-    tcpKeepAlive = mkOption {
-      type = with types; nullOr str;
+    tcpKeepAlive = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "30s";
       description = ''
@@ -33,8 +30,8 @@ let
       '';
     };
 
-    noHappyEyeballs = mkOption {
-      type = with types; nullOr bool;
+    noHappyEyeballs = lib.mkOption {
+      type = with lib.types; nullOr bool;
       default = null;
       example = false;
       description = ''
@@ -42,8 +39,8 @@ let
       '';
     };
 
-    keepAliveConnections = mkOption {
-      type = with types; nullOr int;
+    keepAliveConnections = lib.mkOption {
+      type = with lib.types; nullOr int;
       default = null;
       example = 100;
       description = ''
@@ -51,8 +48,8 @@ let
       '';
     };
 
-    keepAliveTimeout = mkOption {
-      type = with types; nullOr str;
+    keepAliveTimeout = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "1m30s";
       description = ''
@@ -60,8 +57,8 @@ let
       '';
     };
 
-    httpHostHeader = mkOption {
-      type = with types; nullOr str;
+    httpHostHeader = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "";
       description = ''
@@ -69,8 +66,8 @@ let
       '';
     };
 
-    originServerName = mkOption {
-      type = with types; nullOr str;
+    originServerName = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "";
       description = ''
@@ -78,8 +75,8 @@ let
       '';
     };
 
-    caPool = mkOption {
-      type = with types; nullOr (either str path);
+    caPool = lib.mkOption {
+      type = with lib.types; nullOr (either str path);
       default = null;
       example = "";
       description = ''
@@ -87,8 +84,8 @@ let
       '';
     };
 
-    noTLSVerify = mkOption {
-      type = with types; nullOr bool;
+    noTLSVerify = lib.mkOption {
+      type = with lib.types; nullOr bool;
       default = null;
       example = false;
       description = ''
@@ -96,8 +93,8 @@ let
       '';
     };
 
-    disableChunkedEncoding = mkOption {
-      type = with types; nullOr bool;
+    disableChunkedEncoding = lib.mkOption {
+      type = with lib.types; nullOr bool;
       default = null;
       example = false;
       description = ''
@@ -105,8 +102,8 @@ let
       '';
     };
 
-    proxyAddress = mkOption {
-      type = with types; nullOr str;
+    proxyAddress = lib.mkOption {
+      type = with lib.types; nullOr str;
       default = null;
       example = "127.0.0.1";
       description = ''
@@ -114,8 +111,8 @@ let
       '';
     };
 
-    proxyPort = mkOption {
-      type = with types; nullOr int;
+    proxyPort = lib.mkOption {
+      type = with lib.types; nullOr int;
       default = null;
       example = 0;
       description = ''
@@ -123,8 +120,8 @@ let
       '';
     };
 
-    proxyType = mkOption {
-      type = with types; nullOr (enum [ "" "socks" ]);
+    proxyType = lib.mkOption {
+      type = with lib.types; nullOr (enum [ "" "socks" ]);
       default = null;
       example = "";
       description = ''
@@ -138,32 +135,32 @@ let
 in
 {
   options.services.cloudflared = {
-    enable = mkEnableOption "Cloudflare Tunnel client daemon (formerly Argo Tunnel)";
+    enable = lib.mkEnableOption "Cloudflare Tunnel client daemon (formerly Argo Tunnel)";
 
-    user = mkOption {
-      type = types.str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = "cloudflared";
       description = "User account under which Cloudflared runs.";
     };
 
-    group = mkOption {
-      type = types.str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = "cloudflared";
       description = "Group under which cloudflared runs.";
     };
 
-    package = mkPackageOption pkgs "cloudflared" { };
+    package = lib.mkPackageOption pkgs "cloudflared" { };
 
-    tunnels = mkOption {
+    tunnels = lib.mkOption {
       description = ''
         Cloudflare tunnels.
       '';
-      type = types.attrsOf (types.submodule ({ name, ... }: {
+      type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
         options = {
           inherit originRequest;
 
-          credentialsFile = mkOption {
-            type = types.str;
+          credentialsFile = lib.mkOption {
+            type = lib.types.str;
             description = ''
               Credential file.
 
@@ -172,8 +169,8 @@ in
           };
 
           warp-routing = {
-            enabled = mkOption {
-              type = with types; nullOr bool;
+            enabled = lib.mkOption {
+              type = with lib.types; nullOr bool;
               default = null;
               description = ''
                 Enable warp routing.
@@ -183,8 +180,8 @@ in
             };
           };
 
-          default = mkOption {
-            type = types.str;
+          default = lib.mkOption {
+            type = lib.types.str;
             description = ''
               Catch-all service if no ingress matches.
 
@@ -193,13 +190,13 @@ in
             example = "http_status:404";
           };
 
-          ingress = mkOption {
-            type = with types; attrsOf (either str (submodule ({ hostname, ... }: {
+          ingress = lib.mkOption {
+            type = with lib.types; attrsOf (either str (submodule ({ hostname, ... }: {
               options = {
                 inherit originRequest;
 
-                service = mkOption {
-                  type = with types; nullOr str;
+                service = lib.mkOption {
+                  type = with lib.types; nullOr str;
                   default = null;
                   description = ''
                     Service to pass the traffic.
@@ -209,8 +206,8 @@ in
                   example = "http://localhost:80, tcp://localhost:8000, unix:/home/production/echo.sock, hello_world or http_status:404";
                 };
 
-                path = mkOption {
-                  type = with types; nullOr str;
+                path = lib.mkOption {
+                  type = with lib.types; nullOr str;
                   default = null;
                   description = ''
                     Path filter.
@@ -251,11 +248,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.targets =
-      mapAttrs'
+      lib.mapAttrs'
         (name: tunnel:
-          nameValuePair "cloudflared-tunnel-${name}" {
+          lib.nameValuePair "cloudflared-tunnel-${name}" {
             description = "Cloudflare tunnel '${name}' target";
             requires = [ "cloudflared-tunnel-${name}.service" ];
             after = [ "cloudflared-tunnel-${name}.service" ];
@@ -265,41 +262,41 @@ in
         config.services.cloudflared.tunnels;
 
     systemd.services =
-      mapAttrs'
+      lib.mapAttrs'
         (name: tunnel:
           let
             filterConfig = lib.attrsets.filterAttrsRecursive (_: v: ! builtins.elem v [ null [ ] { } ]);
 
-            filterIngressSet = filterAttrs (_: v: builtins.typeOf v == "set");
-            filterIngressStr = filterAttrs (_: v: builtins.typeOf v == "string");
+            filterIngressSet = lib.filterAttrs (_: v: builtins.typeOf v == "set");
+            filterIngressStr = lib.filterAttrs (_: v: builtins.typeOf v == "string");
 
             ingressesSet = filterIngressSet tunnel.ingress;
             ingressesStr = filterIngressStr tunnel.ingress;
 
-            fullConfig = filterConfig {
+            fullConfig = lib.filterConfig {
               tunnel = name;
               "credentials-file" = tunnel.credentialsFile;
-              warp-routing = filterConfig tunnel.warp-routing;
-              originRequest = filterConfig tunnel.originRequest;
+              warp-routing = lib.filterConfig tunnel.warp-routing;
+              originRequest = lib.filterConfig tunnel.originRequest;
               ingress =
                 (map
                   (key: {
                     hostname = key;
-                  } // getAttr key (filterConfig (filterConfig ingressesSet)))
-                  (attrNames ingressesSet))
+                  } // lib.getAttr key (filterConfig (filterConfig ingressesSet)))
+                  (lib.attrNames ingressesSet))
                 ++
                 (map
                   (key: {
                     hostname = key;
-                    service = getAttr key ingressesStr;
+                    service = lib.getAttr key ingressesStr;
                   })
-                  (attrNames ingressesStr))
+                  (lib.attrNames ingressesStr))
                 ++ [{ service = tunnel.default; }];
             };
 
             mkConfigFile = pkgs.writeText "cloudflared.yml" (builtins.toJSON fullConfig);
           in
-          nameValuePair "cloudflared-tunnel-${name}" ({
+          lib.nameValuePair "cloudflared-tunnel-${name}" ({
             after = [ "network.target" "network-online.target" ];
             wants = [ "network.target" "network-online.target" ];
             wantedBy = [ "multi-user.target" ];
@@ -313,17 +310,17 @@ in
         )
         config.services.cloudflared.tunnels;
 
-    users.users = mkIf (cfg.user == "cloudflared") {
+    users.users = lib.mkIf (cfg.user == "cloudflared") {
       cloudflared = {
         group = cfg.group;
         isSystemUser = true;
       };
     };
 
-    users.groups = mkIf (cfg.group == "cloudflared") {
+    users.groups = lib.mkIf (cfg.group == "cloudflared") {
       cloudflared = { };
     };
   };
 
-  meta.maintainers = with maintainers; [ bbigras anpin ];
+  meta.maintainers = with lib.maintainers; [ bbigras anpin ];
 }
