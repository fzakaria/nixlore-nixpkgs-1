From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixos/services.rstudio-server: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:31 +0000
Message-ID: <335603.patch.45bc5974dd41@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/45bc5974dd41d4fcfcea29e8f575cfb7ea77a671
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/rstudio-server/default.nix    | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index 0126e105b3d3..70f665b09e31 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.rstudio-server;
@@ -18,41 +15,41 @@ let
 
 in
 {
-  meta.maintainers = with maintainers; [ jbedo cfhammill ];
+  meta.maintainers = with lib.maintainers; [ jbedo cfhammill ];
 
   options.services.rstudio-server = {
-    enable = mkEnableOption "RStudio server";
+    enable = lib.mkEnableOption "RStudio server";
 
-    serverWorkingDir = mkOption {
-      type = types.str;
+    serverWorkingDir = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/rstudio-server";
       description = ''
         Default working directory for server (server-working-dir in rserver.conf).
       '';
     };
 
-    listenAddr = mkOption {
-      type = types.str;
+    listenAddr = lib.mkOption {
+      type = lib.types.str;
       default = "127.0.0.1";
       description = ''
         Address to listen on (www-address in rserver.conf).
       '';
     };
 
-    package = mkPackageOption pkgs "rstudio-server" {
+    package = lib.mkPackageOption pkgs "rstudio-server" {
       example = "rstudioServerWrapper.override { packages = [ pkgs.rPackages.ggplot2 ]; }";
     };
 
-    rserverExtraConfig = mkOption {
-      type = types.str;
+    rserverExtraConfig = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         Extra contents for rserver.conf.
       '';
     };
 
-    rsessionExtraConfig = mkOption {
-      type = types.str;
+    rsessionExtraConfig = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         Extra contents for resssion.conf.
@@ -61,7 +58,7 @@ in
 
   };
 
-  config = mkIf cfg.enable
+  config = lib.mkIf cfg.enable
     {
       systemd.services.rstudio-server = {
         description = "Rstudio server";
