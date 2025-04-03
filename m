From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/monica: add phpPackage option and pass it to phpfpm pool
Date: Thu, 03 Apr 2025 13:25:43 +0000
Message-ID: <395761.patch.1db72d9afc00@nixpkgs.nixlore.dev>
In-Reply-To: <395761@nixpkgs.nixlore.dev>
References: <395761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395761/commits/1db72d9afc00c9d4d55aff46811a1fbf7413ad04
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes nixosTests.monica failure
---
 nixos/modules/services/web-apps/monica.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 727eb6ea5028..2aec2d9f9109 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -16,7 +16,7 @@ let
   user = cfg.user;
   group = cfg.group;
 
-  php = lib.getExe pkgs.php83;
+  php = lib.getExe cfg.phpPackage;
 
   # shell script for local administration
   artisan = pkgs.writeScriptBin "monica" ''
@@ -38,6 +38,8 @@ in
   options.services.monica = {
     enable = mkEnableOption "monica";
 
+    phpPackage = mkPackageOption pkgs "php83" { };
+
     user = mkOption {
       default = "monica";
       description = "User monica runs as.";
@@ -342,6 +344,7 @@ in
 
     services.phpfpm.pools.monica = {
       inherit user group;
+      phpPackage = cfg.phpPackage;
       phpOptions = ''
         log_errors = on
         post_max_size = ${cfg.maxUploadSize}
