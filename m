From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xivlauncher-rb: Add `zstd` to `steam-run` environment Most of the Wine versions available within the launcher now use zstd compression rather than xz. This is required to resolve https://github.com/rankynbass/XIVLauncher.Core/issues/17.
Date: Sat, 30 Mar 2024 20:05:07 +0000
Message-ID: <300317.patch.0798bc54fa3c@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317/commits/0798bc54fa3c3f9af97232a77ab35c5044d3e530
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xivlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 251d313456ed..54eb390d6c07 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -57,7 +57,7 @@ in
 
     postFixup = lib.optionalString useSteamRun (let
       steam-run = (steam.override {
-        extraPkgs = pkgs: [ pkgs.libunwind ];
+        extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional useRbPatchedLauncher pkgs.zstd;
         extraProfile = ''
           unset TZ
         '';
