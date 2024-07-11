From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] nixos/piped: more small adjustments
Date: Thu, 11 Jul 2024 02:34:18 +0000
Message-ID: <326238.patch.ed0c1d46c2c5@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/ed0c1d46c2c5aea2cefbf53b56ff9a27e256060b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 2084a0844f67..630621012585 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -15,6 +15,7 @@ in {
 
       domain = lib.mkOption {
         type = lib.types.str;
+        default = "piped.localhost";
         description = ''
           The domain Piped Frontend is reachable on.
         '';
@@ -37,7 +38,9 @@ in {
       package = lib.mkPackageOption pkgs "piped-backend" {};
 
       database = {
-        createLocally = lib.mkEnableOption "create a local database with PostgreSQL";
+        createLocally = lib.mkEnableOption "create a local database with PostgreSQL" // lib.mkOption {
+          default = true;
+        };
         host = lib.mkOption {
           type = lib.types.str;
           default = "127.0.0.1";
@@ -59,7 +62,7 @@ in {
 
         database = lib.mkOption {
           type = lib.types.str;
-          default = "piped";
+          default = "piped-backend";
           description = ''
             The database Piped should use.
           '';
@@ -67,7 +70,7 @@ in {
 
         username = lib.mkOption {
           type = lib.types.str;
-          default = "piped";
+          default = "piped-backend";
           description = ''
             The database username Piped should use.
           '';
@@ -115,16 +118,11 @@ in {
       };
 
       nginx = {
-        enable = lib.mkOption {
-          type = lib.types.bool;
-          default = false;
-          description = ''
-            Whether to configure nginx as a reverse proxy for Piped Backend.
-          '';
-        };
+        enable = lib.mkEnableOption "nginx as a reverse proxy for Piped Backend";
 
         domain = lib.mkOption {
           type = lib.types.str;
+          default = "pipedapi.localhost";
           description = ''
             The domain Piped Backend is reachable on.
           '';
@@ -191,6 +189,7 @@ in {
 
         domain = lib.mkOption {
           type = lib.types.str;
+          default = "pipedproxy.localhost";
           description = ''
             The domain Piped Proxy is reachable on.
           '';
