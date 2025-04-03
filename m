From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/agorakit: add phpPackage option and pass it to fpm pool
Date: Thu, 03 Apr 2025 14:54:54 +0000
Message-ID: <395781.patch.d96daf7fdd51@nixpkgs.nixlore.dev>
In-Reply-To: <395781@nixpkgs.nixlore.dev>
References: <395781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395781/commits/d96daf7fdd5155496013c5e2db21094aa7e6d8d3
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/agorakit.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index b7c86d7585dd..7ee53222dc4f 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -13,7 +13,7 @@ let
 
   user = cfg.user;
   group = cfg.group;
-  php = lib.getExe pkgs.php82;
+  php = lib.getExe cfg.phpPackage;
 
   # shell script for local administration
   artisan = pkgs.writeScriptBin "agorakit" ''
@@ -35,6 +35,8 @@ in
   options.services.agorakit = {
     enable = mkEnableOption "agorakit";
 
+    phpPackage = mkPackageOption pkgs "php82" { };
+
     user = mkOption {
       default = "agorakit";
       description = "User agorakit runs as.";
@@ -340,6 +342,7 @@ in
 
     services.phpfpm.pools.agorakit = {
       inherit user group;
+      phpPackage = cfg.phpPackage;
       phpOptions = ''
         log_errors = on
         post_max_size = ${cfg.maxUploadSize}
