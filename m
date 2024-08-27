From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/53] nixos/services.lighttpd.collectd: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:40 +0000
Message-ID: <337799.patch.a2291569df9c@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/a2291569df9c60dcb9f650d900958b884eeae533
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/lighttpd/collectd.nix      | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/collectd.nix b/nixos/modules/services/web-servers/lighttpd/collectd.nix
index c34bb2c3706d..adf8a4984f77 100644
--- a/nixos/modules/services/web-servers/lighttpd/collectd.nix
+++ b/nixos/modules/services/web-servers/lighttpd/collectd.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.lighttpd.collectd;
   opt = options.services.lighttpd.collectd;
@@ -31,12 +28,12 @@ in
 
   options.services.lighttpd.collectd = {
 
-    enable = mkEnableOption "collectd subservice accessible at http://yourserver/collectd";
+    enable = lib.mkEnableOption "collectd subservice accessible at http://yourserver/collectd";
 
-    collectionCgi = mkOption {
-      type = types.path;
+    collectionCgi = lib.mkOption {
+      type = lib.types.path;
       default = defaultCollectionCgi;
-      defaultText = literalMD ''
+      defaultText = lib.literalMD ''
         `config.${options.services.collectd.package}` configured for lighttpd
       '';
       description = ''
@@ -46,7 +43,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.lighttpd.enableModules = [
       "mod_cgi"
       "mod_alias"
