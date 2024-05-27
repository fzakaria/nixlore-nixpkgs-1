From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/steam: add option fontPackages"
Date: Mon, 27 May 2024 15:48:04 +0000
Message-ID: <315120.patch.8ed61d15ff88@nixpkgs.nixlore.dev>
In-Reply-To: <315120@nixpkgs.nixlore.dev>
References: <315120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315120/commits/8ed61d15ff8818483f66ce6786dd1b75db333d99
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7f86c8842a5d4686b86bded1c29e2ef22304eab3.
---
 nixos/modules/programs/steam.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index ef88979b4023..acea496e44a9 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -100,18 +100,6 @@ in {
       '';
     };
 
-    fontPackages = lib.mkOption {
-      type = lib.types.listOf lib.types.package;
-      default = config.fonts.packages;
-      defaultText = lib.literalExpression "fonts.packages";
-      example = lib.literalExpression "with pkgs; [ source-han-sans ]";
-      description = ''
-        Font packages to use in Steam.
-
-        Defaults to system fonts, but could be overridden to use other fonts — useful for users who would like to customize CJK fonts used in Steam. According to the [upstream issue](https://github.com/ValveSoftware/steam-for-linux/issues/10422#issuecomment-1944396010), Steam only follows the per-user fontconfig configuration.
-      '';
-    };
-
     remotePlay.openFirewall = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -184,8 +172,6 @@ in {
       };
     };
 
-    programs.steam.extraPackages = cfg.fontPackages;
-
     programs.gamescope.enable = lib.mkDefault cfg.gamescopeSession.enable;
     services.displayManager.sessionPackages = lib.mkIf cfg.gamescopeSession.enable [ gamescopeSessionFile ];
 
