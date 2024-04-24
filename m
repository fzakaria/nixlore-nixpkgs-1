From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcaselector: don't wrap executable twice
Date: Wed, 24 Apr 2024 14:18:36 +0000
Message-ID: <306545.patch.305376c49cdf@nixpkgs.nixlore.dev>
In-Reply-To: <306545@nixpkgs.nixlore.dev>
References: <306545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306545/commits/305376c49cdf38d8b233aa9bc67a4a79d34c0272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bcdfaccf4c1bbd0a0fdb6f89ce80e596ea3e22b)
---
 pkgs/tools/games/minecraft/mcaselector/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
index ec9870b696df..9b1376332469 100644
--- a/pkgs/tools/games/minecraft/mcaselector/default.nix
+++ b/pkgs/tools/games/minecraft/mcaselector/default.nix
@@ -20,13 +20,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ jre makeWrapper wrapGAppsHook ];
 
+  dontWrapGApps = true;
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/{bin,lib/mcaselector}
     cp $src $out/lib/mcaselector/mcaselector.jar
     makeWrapper ${jre}/bin/java $out/bin/mcaselector \
-      --add-flags "-jar $out/lib/mcaselector/mcaselector.jar"
+      --add-flags "-jar $out/lib/mcaselector/mcaselector.jar" \
+      ${gappsWrapperArgs[@]}
 
     runHook postInstall
   '';
