From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/56] nixos/services.networking.websockify: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:46 +0000
Message-ID: <337780.patch.41cd65369cc1@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/41cd65369cc1f04a4e86f104d3f1d2fda8ad5edf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/websockify.nix        | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/websockify.nix b/nixos/modules/services/networking/websockify.nix
index c9219fc17d51..5ca2eb3d3d17 100644
--- a/nixos/modules/services/networking/websockify.nix
+++ b/nixos/modules/services/networking/websockify.nix
@@ -4,44 +4,41 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.networking.websockify;
 in
 {
   options = {
     services.networking.websockify = {
-      enable = mkOption {
+      enable = lib.mkOption {
         description = "Whether to enable websockify to forward websocket connections to TCP connections.";
 
         default = false;
 
-        type = types.bool;
+        type = lib.types.bool;
       };
 
-      sslCert = mkOption {
+      sslCert = lib.mkOption {
         description = "Path to the SSL certificate.";
-        type = types.path;
+        type = lib.types.path;
       };
 
-      sslKey = mkOption {
+      sslKey = lib.mkOption {
         description = "Path to the SSL key.";
         default = cfg.sslCert;
-        defaultText = literalExpression "config.services.networking.websockify.sslCert";
-        type = types.path;
+        defaultText = lib.literalExpression "config.services.networking.websockify.sslCert";
+        type = lib.types.path;
       };
 
-      portMap = mkOption {
+      portMap = lib.mkOption {
         description = "Ports to map by default.";
         default = { };
-        type = types.attrsOf types.int;
+        type = lib.types.attrsOf lib.types.int;
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services."websockify@" = {
       description = "Service to forward websocket connections to TCP connections (from port:to port %I)";
       script = ''
@@ -55,7 +52,7 @@ in
     systemd.targets.default-websockify = {
       description = "Target to start all default websockify@ services";
       unitConfig.X-StopOnReconfiguration = true;
-      wants = mapAttrsToList (name: value: "websockify@${name}:${toString value}.service") cfg.portMap;
+      wants = lib.mapAttrsToList (name: value: "websockify@${name}:${toString value}.service") cfg.portMap;
       wantedBy = [ "multi-user.target" ];
     };
   };
