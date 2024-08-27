From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] nixos/services.gitweb: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:42 +0000
Message-ID: <337799.patch.b55170bd8336@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/b55170bd8336d3b8acdf65dee92a4011989b601e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/lighttpd/gitweb.nix  | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/gitweb.nix b/nixos/modules/services/web-servers/lighttpd/gitweb.nix
index 0b138bc5c26a..b20f01d2af74 100644
--- a/nixos/modules/services/web-servers/lighttpd/gitweb.nix
+++ b/nixos/modules/services/web-servers/lighttpd/gitweb.nix
@@ -4,13 +4,10 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.gitweb;
   package = pkgs.gitweb.override (
-    optionalAttrs cfg.gitwebTheme {
+    lib.optionalAttrs cfg.gitwebTheme {
       gitwebTheme = true;
     }
   );
@@ -20,9 +17,9 @@ in
 
   options.services.lighttpd.gitweb = {
 
-    enable = mkOption {
+    enable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         If true, enable gitweb in lighttpd. Access it at http://yourserver/gitweb
       '';
@@ -30,7 +27,7 @@ in
 
   };
 
-  config = mkIf config.services.lighttpd.gitweb.enable {
+  config = lib.mkIf config.services.lighttpd.gitweb.enable {
 
     # declare module dependencies
     services.lighttpd.enableModules = [
