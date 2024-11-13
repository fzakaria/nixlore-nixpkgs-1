From: "bodby" <49784526+bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] shantell-sans: add install hooks
Date: Wed, 13 Nov 2024 08:55:33 +0000
Message-ID: <355623.patch.bf84794ff55a@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/bf84794ff55af687921ecd25cd82f0efad102a8d
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/data/fonts/shantell-sans/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
index fbfd8dd3a2bf..f90b019e6fbf 100644
--- a/pkgs/data/fonts/shantell-sans/default.nix
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -14,10 +14,12 @@ stdenvNoCC.mkDerivation rec {
   };
 
   installPhase = ''
+    runHook preInstall
     install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
 
     install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
     mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
+    runHook postInstall
   '';
 
   meta = with lib; {
