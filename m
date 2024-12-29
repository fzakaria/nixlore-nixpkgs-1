From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/47] nixos/services.alps: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:19 +0000
Message-ID: <369234.patch.732cbe23a134@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/732cbe23a1340fe7c39c7a04583675bf0bb51bb4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/alps.nix | 45 +++++++++++-------------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
index 0a0925856e71..252c3260c6df 100644
--- a/nixos/modules/services/web-apps/alps.nix
+++ b/nixos/modules/services/web-apps/alps.nix
@@ -4,34 +4,31 @@
   config,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.alps;
 in
 {
   options.services.alps = {
-    enable = mkEnableOption "alps";
+    enable = lib.mkEnableOption "alps";
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 1323;
       description = ''
         TCP port the service should listen on.
       '';
     };
 
-    bindIP = mkOption {
+    bindIP = lib.mkOption {
       default = "[::]";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         The IP the service should listen on.
       '';
     };
 
-    theme = mkOption {
-      type = types.enum [
+    theme = lib.mkOption {
+      type = lib.types.enum [
         "alps"
         "sourcehut"
       ];
@@ -42,16 +39,16 @@ in
     };
 
     imaps = {
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 993;
         description = ''
           The IMAPS server port.
         '';
       };
 
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = "[::1]";
         example = "mail.example.org";
         description = ''
@@ -61,16 +58,16 @@ in
     };
 
     smtps = {
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 465;
         description = ''
           The SMTPS server port.
         '';
       };
 
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = cfg.imaps.host;
         defaultText = "services.alps.imaps.host";
         example = "mail.example.org";
@@ -80,15 +77,15 @@ in
       };
     };
 
-    package = mkOption {
+    package = lib.mkOption {
       internal = true;
-      type = types.package;
+      type = lib.types.package;
       default = pkgs.alps;
     };
 
-    args = mkOption {
+    args = lib.mkOption {
       internal = true;
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [
         "-addr"
         "${cfg.bindIP}:${toString cfg.port}"
@@ -100,7 +97,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.alps = {
       description = "alps is a simple and extensible webmail.";
       documentation = [ "https://git.sr.ht/~migadu/alps" ];
@@ -112,7 +109,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/alps ${escapeShellArgs cfg.args}";
+        ExecStart = "${cfg.package}/bin/alps ${lib.escapeShellArgs cfg.args}";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         DynamicUser = true;
