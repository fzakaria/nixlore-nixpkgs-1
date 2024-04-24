From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcaselector: correctly escape bash variable
Date: Wed, 24 Apr 2024 14:18:37 +0000
Message-ID: <306545.patch.c24fb6aec5db@nixpkgs.nixlore.dev>
In-Reply-To: <306545@nixpkgs.nixlore.dev>
References: <306545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306545/commits/c24fb6aec5db0692109897c0e4814bd12d0c2430
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cf87e49b4a2b0af644b9e958c746383d4b041a3)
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
