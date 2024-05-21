From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/navidrome: fix settings type"
Date: Tue, 21 May 2024 19:23:41 +0000
Message-ID: <313464.patch.479733ab2be8@nixpkgs.nixlore.dev>
In-Reply-To: <313464@nixpkgs.nixlore.dev>
References: <313464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313464/commits/479733ab2be8fbe150c5b487eff47ea23d5218d8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 18e089be7feb381d5fb7defb1648706d64c5c7c4.
---
 nixos/modules/services/audio/navidrome.nix | 27 ++++------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index a592d3be1022..ca1cd6ca43af 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -7,12 +7,7 @@
 
 let
   inherit (lib) mkEnableOption mkPackageOption mkOption maintainers;
-  inherit (lib.types)
-    bool
-    port
-    str
-    submodule
-    ;
+  inherit (lib.types) bool str;
   cfg = config.services.navidrome;
   settingsFormat = pkgs.formats.json { };
 in
@@ -25,22 +20,10 @@ in
       package = mkPackageOption pkgs "navidrome" { };
 
       settings = mkOption {
-        type = submodule {
-          freeformType = settingsFormat.type;
-
-          options = {
-            Address = mkOption {
-              default = "127.0.0.1";
-              description = "Address to run Navidrome on.";
-              type = str;
-            };
-
-            Port = mkOption {
-              default = 4533;
-              description = "Port to run Navidrome on.";
-              type = port;
-            };
-          };
+        type = settingsFormat.type;
+        default = {
+          Address = "127.0.0.1";
+          Port = 4533;
         };
         example = {
           MusicFolder = "/mnt/music";
