From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] nixos/services.pgpkeyserver-lite: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:15 +0000
Message-ID: <337799.patch.4a9d718b3eb1@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/4a9d718b3eb1baecab4c9a23dab270d92d703e2d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/pgpkeyserver-lite.nix   | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
index ff533bb669c9..470588ec0268 100644
--- a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
+++ b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.pgpkeyserver-lite;
@@ -24,30 +21,30 @@ in
 
     services.pgpkeyserver-lite = {
 
-      enable = mkEnableOption "pgpkeyserver-lite on a nginx vHost proxying to a gpg keyserver";
+      enable = lib.mkEnableOption "pgpkeyserver-lite on a nginx vHost proxying to a gpg keyserver";
 
-      package = mkPackageOption pkgs "pgpkeyserver-lite" { };
+      package = lib.mkPackageOption pkgs "pgpkeyserver-lite" { };
 
-      hostname = mkOption {
-        type = types.str;
+      hostname = lib.mkOption {
+        type = lib.types.str;
         description = ''
           Which hostname to set the vHost to that is proxying to sks.
         '';
       };
 
-      hkpAddress = mkOption {
+      hkpAddress = lib.mkOption {
         default = builtins.head sksCfg.hkpAddress;
-        defaultText = literalExpression "head config.${sksOpt.hkpAddress}";
-        type = types.str;
+        defaultText = lib.literalExpression "head config.${sksOpt.hkpAddress}";
+        type = lib.types.str;
         description = ''
           Which IP address the sks-keyserver is listening on.
         '';
       };
 
-      hkpPort = mkOption {
+      hkpPort = lib.mkOption {
         default = sksCfg.hkpPort;
-        defaultText = literalExpression "config.${sksOpt.hkpPort}";
-        type = types.int;
+        defaultText = lib.literalExpression "config.${sksOpt.hkpPort}";
+        type = lib.types.int;
         description = ''
           Which port the sks-keyserver is listening on.
         '';
@@ -55,7 +52,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.nginx.enable = true;
 
