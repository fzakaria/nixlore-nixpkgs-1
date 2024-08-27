From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] nixos/services.phylactery: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:16 +0000
Message-ID: <337799.patch.dcc639d82180@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/dcc639d8218000cccd78caeef3593a378e0cdfa1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/phylactery.nix  | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
index 49539affde6c..db0094c61dcb 100644
--- a/nixos/modules/services/web-apps/phylactery.nix
+++ b/nixos/modules/services/web-apps/phylactery.nix
@@ -4,35 +4,33 @@
   pkgs,
   ...
 }:
-
-with lib;
 let
   cfg = config.services.phylactery;
 in
 {
   options.services.phylactery = {
-    enable = mkEnableOption "Phylactery server";
+    enable = lib.mkEnableOption "Phylactery server";
 
-    host = mkOption {
-      type = types.str;
+    host = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = "Listen host for Phylactery";
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       description = "Listen port for Phylactery";
     };
 
-    library = mkOption {
-      type = types.path;
+    library = lib.mkOption {
+      type = lib.types.path;
       description = "Path to CBZ library";
     };
 
-    package = mkPackageOption pkgs "phylactery" { };
+    package = lib.mkPackageOption pkgs "phylactery" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.phylactery = {
       environment = {
         PHYLACTERY_ADDRESS = "${cfg.host}:${toString cfg.port}";
@@ -49,5 +47,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ McSinyx ];
+  meta.maintainers = with lib.maintainers; [ McSinyx ];
 }
