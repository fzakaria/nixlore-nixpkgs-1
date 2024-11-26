From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] shattered-pixel-dungeon: pin to Gradle 8
Date: Tue, 26 Nov 2024 03:02:00 +0000
Message-ID: <359177.patch.b433620b611e@nixpkgs.nixlore.dev>
In-Reply-To: <359177@nixpkgs.nixlore.dev>
References: <359177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359177/commits/b433620b611ec01493cf5fc4d24a1a7d338683db
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shattered-pixel-dungeon/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/shattered-pixel-dungeon/generic.nix b/pkgs/games/shattered-pixel-dungeon/generic.nix
index 3e81c54bba91..30d7f3f47260 100644
--- a/pkgs/games/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/games/shattered-pixel-dungeon/generic.nix
@@ -10,7 +10,7 @@
 , lib
 , stdenv
 , makeWrapper
-, gradle
+, gradle_8
 , perl
 , jre
 , libGL
@@ -55,6 +55,9 @@ let
 
   depsPath' = if depsPath != null then depsPath else ./. + "/${pname}/deps.json";
 
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+
 in stdenv.mkDerivation (cleanAttrs // {
   inherit pname version src patches postPatch;
 
