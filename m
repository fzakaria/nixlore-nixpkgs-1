From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/47] nixos/services.eintopf: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:30 +0000
Message-ID: <369234.patch.a3616aac66d8@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/a3616aac66d8221dd6d179b9ab069be7e15c8f6c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/eintopf.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/eintopf.nix b/nixos/modules/services/web-apps/eintopf.nix
index c814e58f6aca..2fd2cb1ee9e4 100644
--- a/nixos/modules/services/web-apps/eintopf.nix
+++ b/nixos/modules/services/web-apps/eintopf.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.eintopf;
@@ -15,17 +12,17 @@ in
 {
   options.services.eintopf = {
 
-    enable = mkEnableOption "Eintopf community event calendar web app";
+    enable = lib.mkEnableOption "Eintopf community event calendar web app";
 
-    settings = mkOption {
-      type = types.attrsOf types.str;
+    settings = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       default = { };
       description = ''
         Settings to configure web service. See
         <https://codeberg.org/Klasse-Methode/eintopf/src/branch/main/DEPLOYMENT.md>
         for available options.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           EINTOPF_ADDR = ":1234";
           EINTOPF_ADMIN_EMAIL = "admin@example.org";
@@ -35,7 +32,7 @@ in
     };
 
     secrets = lib.mkOption {
-      type = with types; listOf path;
+      type = with lib.types; listOf path;
       description = ''
         A list of files containing the various secrets. Should be in the
         format expected by systemd's `EnvironmentFile` directory.
@@ -45,7 +42,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.eintopf = {
       description = "Community event calendar web app";
