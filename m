From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xivlauncher: add gamemode support
Date: Mon, 07 Apr 2025 12:22:05 +0000
Message-ID: <396815.patch.b5b1c6d6c93f@nixpkgs.nixlore.dev>
In-Reply-To: <396815@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815/commits/b5b1c6d6c93f46f3be8d6e39774b9a1786a7a4d5
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xivlauncher.nix  | 11 ++++++++++-
 pkgs/by-name/xi/xivlauncher/package.nix |  3 ++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
index dc27c28677df..df627b990472 100644
--- a/nixos/modules/programs/xivlauncher.nix
+++ b/nixos/modules/programs/xivlauncher.nix
@@ -10,10 +10,19 @@ in
 {
   options.programs.xivlauncher = {
     enable = lib.mkEnableOption "Custom launcher for FFXIV";
+
+    enableGameMode = lib.mkOption {
+      type = lib.types.bool;
+      default = config.programs.gamemode.enable;
+      defaultText = lib.literalExpression "config.programs.gamemode.enable";
+      description = ''
+        Whether to enable GameMode to optimise system performance on demand.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.xivlauncher ];
+    environment.systemPackages = [ (pkgs.xivlauncher.override { useGameMode = cfg.enableGameMode; }) ];
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index f56b6fbd68c3..f94c463a2bfd 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -14,6 +14,7 @@
   makeDesktopItem,
   makeWrapper,
   useSteamRun ? true,
+  useGameMode ? false,
 }:
 
 let
@@ -72,7 +73,7 @@ buildDotnetModule rec {
       let
         steam-run =
           (steam.override {
-            extraPkgs = pkgs: [ pkgs.libunwind ];
+            extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional useGameMode pkgs.gamemode;
             extraProfile = ''
               unset TZ
             '';
