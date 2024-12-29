From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/47] nixos/services.convos: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:26 +0000
Message-ID: <369234.patch.bf41ccfe7546@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/bf41ccfe75460bbcbfdd8b972f95bab65a485ae1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/convos.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
index e99edf0cc35d..a059220bce64 100644
--- a/nixos/modules/services/web-apps/convos.nix
+++ b/nixos/modules/services/web-apps/convos.nix
@@ -4,29 +4,26 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.convos;
 in
 {
   options.services.convos = {
-    enable = mkEnableOption "Convos";
-    listenPort = mkOption {
-      type = types.port;
+    enable = lib.mkEnableOption "Convos";
+    listenPort = lib.mkOption {
+      type = lib.types.port;
       default = 3000;
       example = 8080;
       description = "Port the web interface should listen on";
     };
-    listenAddress = mkOption {
-      type = types.str;
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
       default = "*";
       example = "127.0.0.1";
       description = "Address or host the web interface should listen on";
     };
-    reverseProxy = mkOption {
-      type = types.bool;
+    reverseProxy = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Enables reverse proxy support. This will allow Convos to automatically
@@ -37,7 +34,7 @@ in
       '';
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.convos = {
       description = "Convos Service";
       wantedBy = [ "multi-user.target" ];
