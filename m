From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcaselector: correctly escape bash variable
Date: Fri, 12 Jan 2024 16:41:46 +0000
Message-ID: <280536.patch.0cf87e49b4a2@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536/commits/0cf87e49b4a2b0af644b9e958c746383d4b041a3
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/minecraft/mcaselector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
index 9b1376332469..8a23763e3acb 100644
--- a/pkgs/tools/games/minecraft/mcaselector/default.nix
+++ b/pkgs/tools/games/minecraft/mcaselector/default.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp $src $out/lib/mcaselector/mcaselector.jar
     makeWrapper ${jre}/bin/java $out/bin/mcaselector \
       --add-flags "-jar $out/lib/mcaselector/mcaselector.jar" \
-      ${gappsWrapperArgs[@]}
+      ''${gappsWrapperArgs[@]}
 
     runHook postInstall
   '';
