From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: include fonts from system
Date: Tue, 09 Apr 2024 16:09:15 +0000
Message-ID: <302862.patch.6af85f44e97d@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862/commits/6af85f44e97d131271fc97149f5c3529500e05cc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 0fa6b90cfff2..d4adf7105364 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -55,6 +55,10 @@ in {
             then [ package ] ++ extraPackages
             else [ package32 ] ++ extraPackages32;
         in prevLibs ++ additionalLibs;
+        extraPkgs = pkgs: let
+          prevPkgs = if prev ? extraPkgs then prev.extraPkgs pkgs else [ ];
+        in prevPkgs ++ config.fonts.packages;
+
       } // optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice)
       {
         buildFHSEnv = pkgs.buildFHSEnv.override {
