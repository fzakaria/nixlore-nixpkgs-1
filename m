From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: move phpPackage default into option
Date: Wed, 09 Jul 2025 14:11:14 +0000
Message-ID: <423792.patch.81edb3c9865b@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792/commits/81edb3c9865bbf6a6cbb98337ed0b2e69edfa099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to be accessed like options.services.nextcloud.phpPackage.default

(cherry picked from commit 5a7afe0a331f97d7dbc65abe38f9a1807d2d753d)
---
 nixos/modules/services/web-apps/nextcloud.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 54cbd2f4a18e..1d0cd68a1b31 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -436,6 +436,7 @@ in
       ];
     };
     phpPackage = mkPackageOption pkgs "php" {
+      default = [ "php83" ];
       example = "php82";
     };
 
@@ -1072,8 +1073,6 @@ in
             nextcloud31
         );
 
-      services.nextcloud.phpPackage = pkgs.php83;
-
       services.nextcloud.phpOptions = mkMerge [
         (mapAttrs (const mkOptionDefault) defaultPHPSettings)
         {
