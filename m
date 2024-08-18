From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] nixos/services.birdwatcher: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:26 +0000
Message-ID: <335631.patch.416649cbe631@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/416649cbe631f1f37897f3aeffc6cbfa69fef60b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/birdwatcher.nix       | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/birdwatcher.nix b/nixos/modules/services/networking/birdwatcher.nix
index 4baab1e60a2d..434f0e2095f3 100644
--- a/nixos/modules/services/networking/birdwatcher.nix
+++ b/nixos/modules/services/networking/birdwatcher.nix
@@ -1,31 +1,28 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.birdwatcher;
 in
 {
   options = {
     services.birdwatcher = {
-      package = mkPackageOption pkgs "birdwatcher" { };
-      enable = mkEnableOption "Birdwatcher";
-      flags = mkOption {
+      package = lib.mkPackageOption pkgs "birdwatcher" { };
+      enable = lib.mkEnableOption "Birdwatcher";
+      flags = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         example = [ "-worker-pool-size 16" "-6" ];
         description = ''
           Flags to append to the program call
         '';
       };
 
-      settings = mkOption {
-        type = types.lines;
+      settings = lib.mkOption {
+        type = lib.types.lines;
         default = { };
         description = ''
           birdwatcher configuration, for configuration options see the example on [github](https://github.com/alice-lg/birdwatcher/blob/master/etc/birdwatcher/birdwatcher.conf)
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [server]
           allow_from = []
           allow_uncached = false
@@ -72,7 +69,7 @@ in
   };
 
   config =
-    let flagsStr = escapeShellArgs cfg.flags;
+    let flagsStr = lib.escapeShellArgs cfg.flags;
     in lib.mkIf cfg.enable {
       environment.etc."birdwatcher/birdwatcher.conf".source = pkgs.writeTextFile {
         name = "birdwatcher.conf";
