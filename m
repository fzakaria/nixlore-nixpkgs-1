From: "LeixB" <abone9999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcaselector: add wrapGAppsHook
Date: Fri, 12 Jan 2024 16:41:44 +0000
Message-ID: <280536.patch.7dfacd893582@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536/commits/7dfacd893582e4eff8fe00461a25b2c5996d7e71
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/minecraft/mcaselector/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
index 0cf48dbe0b6b..ec9870b696df 100644
--- a/pkgs/tools/games/minecraft/mcaselector/default.nix
+++ b/pkgs/tools/games/minecraft/mcaselector/default.nix
@@ -2,6 +2,7 @@
 , stdenvNoCC
 , fetchurl
 , makeWrapper
+, wrapGAppsHook
 , jre
 }:
 
@@ -17,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontUnpack = true;
   dontBuild = true;
 
-  nativeBuildInputs = [ jre makeWrapper ];
+  nativeBuildInputs = [ jre makeWrapper wrapGAppsHook ];
 
   installPhase = ''
     runHook preInstall
