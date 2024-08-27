From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/53] nixos/services.lighttpd.cgit: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:39 +0000
Message-ID: <337799.patch.aee5a77b4663@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/aee5a77b466396947efc56290ce4f8503a8e19ce
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/lighttpd/cgit.nix    | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/cgit.nix b/nixos/modules/services/web-servers/lighttpd/cgit.nix
index fed636f62fa5..157ec94ccd1e 100644
--- a/nixos/modules/services/web-servers/lighttpd/cgit.nix
+++ b/nixos/modules/services/web-servers/lighttpd/cgit.nix
@@ -4,12 +4,9 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.lighttpd.cgit;
-  pathPrefix = optionalString (stringLength cfg.subdir != 0) ("/" + cfg.subdir);
+  pathPrefix = lib.optionalString (lib.stringLength cfg.subdir != 0) ("/" + cfg.subdir);
   configFile = pkgs.writeText "cgitrc" ''
     # default paths to static assets
     css=${pathPrefix}/cgit.css
@@ -24,28 +21,28 @@ in
 
   options.services.lighttpd.cgit = {
 
-    enable = mkOption {
+    enable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         If true, enable cgit (fast web interface for git repositories) as a
         sub-service in lighttpd.
       '';
     };
 
-    subdir = mkOption {
+    subdir = lib.mkOption {
       default = "cgit";
       example = "";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         The subdirectory in which to serve cgit. The web application will be
         accessible at http://yourserver/''${subdir}
       '';
     };
 
-    configText = mkOption {
+    configText = lib.mkOption {
       default = "";
-      example = literalExpression ''
+      example = lib.literalExpression ''
         '''
           source-filter=''${pkgs.cgit}/lib/cgit/filters/syntax-highlighting.py
           about-filter=''${pkgs.cgit}/lib/cgit/filters/about-formatting.sh
@@ -53,7 +50,7 @@ in
           scan-path=/srv/git
         '''
       '';
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Verbatim contents of the cgit runtime configuration file. Documentation
         (with cgitrc example file) is available in "man cgitrc". Or online:
@@ -63,7 +60,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # make the cgitrc manpage available
     environment.systemPackages = [ pkgs.cgit ];
