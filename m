From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/53] nixos/services.prosody-filer: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:21 +0000
Message-ID: <337799.patch.0aa4aa9c3d71@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/0aa4aa9c3d71aad4da70628aa0c9c08cf60c08f0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/prosody-filer.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
index 93bc37a5be54..e53d241d5ba1 100644
--- a/nixos/modules/services/web-apps/prosody-filer.nix
+++ b/nixos/modules/services/web-apps/prosody-filer.nix
@@ -4,8 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
 let
 
   cfg = config.services.prosody-filer;
@@ -17,9 +15,9 @@ in
 
   options = {
     services.prosody-filer = {
-      enable = mkEnableOption "Prosody Filer XMPP upload file server";
+      enable = lib.mkEnableOption "Prosody Filer XMPP upload file server";
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = ''
           Configuration for Prosody Filer.
           Refer to <https://github.com/ThomasLeister/prosody-filer#configure-prosody-filer> for details on supported values.
@@ -32,7 +30,7 @@ in
           storeDir = "/srv/http/nginx/prosody-upload";
         };
 
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           {
             listenport = mkDefault "127.0.0.1:5050";
             uploadSubDir = mkDefault "upload/";
@@ -42,10 +40,10 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.prosody-filer.settings = {
-      listenport = mkDefault "127.0.0.1:5050";
-      uploadSubDir = mkDefault "upload/";
+      listenport = lib.mkDefault "127.0.0.1:5050";
+      uploadSubDir = lib.mkDefault "upload/";
     };
 
     users.users.prosody-filer = {
