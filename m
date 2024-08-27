From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/53] nixos/services.nginx.gitweb: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:48 +0000
Message-ID: <337799.patch.ed20da797509@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/ed20da797509f5d82b240694626c2ecf5bca6121
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/gitweb.nix     | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
index c379245c5bff..bf18b4d54b6b 100644
--- a/nixos/modules/services/web-servers/nginx/gitweb.nix
+++ b/nixos/modules/services/web-servers/nginx/gitweb.nix
@@ -4,14 +4,11 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.nginx.gitweb;
   gitwebConfig = config.services.gitweb;
   package = pkgs.gitweb.override (
-    optionalAttrs gitwebConfig.gitwebTheme {
+    lib.optionalAttrs gitwebConfig.gitwebTheme {
       gitwebTheme = true;
     }
   );
@@ -21,41 +18,41 @@ in
 
   options.services.nginx.gitweb = {
 
-    enable = mkOption {
+    enable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         If true, enable gitweb in nginx.
       '';
     };
 
-    location = mkOption {
+    location = lib.mkOption {
       default = "/gitweb";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Location to serve gitweb on.
       '';
     };
 
-    user = mkOption {
+    user = lib.mkOption {
       default = "nginx";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Existing user that the CGI process will belong to. (Default almost surely will do.)
       '';
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       default = "nginx";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Group that the CGI process will belong to. (Set to `config.services.gitolite.group` if you are using gitolite.)
       '';
     };
 
-    virtualHost = mkOption {
+    virtualHost = lib.mkOption {
       default = "_";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         VirtualHost to serve gitweb on. Default is catch-all.
       '';
@@ -63,7 +60,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.gitweb = {
       description = "GitWeb service";
