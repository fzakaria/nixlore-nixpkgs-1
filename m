From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shattered-pixel-dungeon: fix evaluation on Nix 2.3.18
Date: Mon, 22 Jul 2024 18:07:09 +0000
Message-ID: <329212.patch.422f60a99282@nixpkgs.nixlore.dev>
In-Reply-To: <329212@nixpkgs.nixlore.dev>
References: <329212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212/commits/422f60a992828af40dc41b6528c67d581019e18c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce, run `nix shell nixpkgs#nixVersions.minimum --command nix-build -A shattered-pixel-dungeon`
---
 pkgs/games/shattered-pixel-dungeon/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/shattered-pixel-dungeon/generic.nix b/pkgs/games/shattered-pixel-dungeon/generic.nix
index 7f2f3a14a4d2..3e81c54bba91 100644
--- a/pkgs/games/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/games/shattered-pixel-dungeon/generic.nix
@@ -53,7 +53,7 @@ let
     keywords = [ "roguelike" "dungeon" "crawler" ];
   };
 
-  depsPath' = if depsPath != null then depsPath else ./${pname}/deps.json;
+  depsPath' = if depsPath != null then depsPath else ./. + "/${pname}/deps.json";
 
 in stdenv.mkDerivation (cleanAttrs // {
   inherit pname version src patches postPatch;
