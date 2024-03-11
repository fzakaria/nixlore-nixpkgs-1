From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vaultwarden: drop lib.mdDoc
Date: Mon, 11 Mar 2024 15:33:42 +0000
Message-ID: <295016.patch.4799ffc61db0@nixpkgs.nixlore.dev>
In-Reply-To: <295016@nixpkgs.nixlore.dev>
References: <295016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295016/commits/4799ffc61db05b132c080c7bca99b1f9cb754713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/vaultwarden/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index e925319374af..b2920931f9a9 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -37,12 +37,12 @@ in {
   ];
 
   options.services.vaultwarden = {
-    enable = lib.mkEnableOption (lib.mdDoc "vaultwarden");
+    enable = lib.mkEnableOption "vaultwarden";
 
     dbBackend = lib.mkOption {
       type = lib.types.enum [ "sqlite" "mysql" "postgresql" ];
       default = "sqlite";
-      description = lib.mdDoc ''
+      description = ''
         Which database backend vaultwarden will be using.
       '';
     };
@@ -50,7 +50,7 @@ in {
     backupDir = lib.mkOption {
       type = with lib.types; nullOr str;
       default = null;
-      description = lib.mdDoc ''
+      description = ''
         The directory under which vaultwarden will backup its persistent data.
       '';
       example = "/var/backup/vaultwarden";
@@ -99,7 +99,7 @@ in {
           SMTP_FROM_NAME = "example.com Bitwarden server";
         }
       '';
-      description = lib.mdDoc ''
+      description = ''
         The configuration of vaultwarden is done through environment variables,
         therefore it is recommended to use upper snake case (e.g. {env}`DISABLE_2FA_REMEMBER`).
 
@@ -127,7 +127,7 @@ in {
       type = with lib.types; nullOr path;
       default = null;
       example = "/var/lib/vaultwarden.env";
-      description = lib.mdDoc ''
+      description = ''
         Additional environment file as defined in {manpage}`systemd.exec(5)`.
 
         Secrets like {env}`ADMIN_TOKEN` and {env}`SMTP_PASSWORD`
@@ -161,7 +161,7 @@ in {
       type = lib.types.package;
       default = pkgs.vaultwarden.webvault;
       defaultText = lib.literalExpression "pkgs.vaultwarden.webvault";
-      description = lib.mdDoc "Web vault package to use.";
+      description = "Web vault package to use.";
     };
   };
 
