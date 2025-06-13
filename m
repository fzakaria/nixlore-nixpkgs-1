From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comic-neue: fetch source from GitHub
Date: Fri, 13 Jun 2025 15:07:39 +0000
Message-ID: <416476.patch.52aa361b92ed@nixpkgs.nixlore.dev>
In-Reply-To: <416476@nixpkgs.nixlore.dev>
References: <416476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416476/commits/52aa361b92eddf6d0cadce2a7151f39f09e68c38
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The site comicneue.com is gone now, so fetch sources from GitHub instead.
---
 pkgs/by-name/co/comic-neue/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix
index 0926f184ecef..32cfe6cb13a8 100644
--- a/pkgs/by-name/co/comic-neue/package.nix
+++ b/pkgs/by-name/co/comic-neue/package.nix
@@ -9,21 +9,20 @@ stdenv.mkDerivation rec {
   version = "2.51";
 
   src = fetchzip {
-    url = "http://comicneue.com/${pname}-${version}.zip";
-    sha256 = "sha256-DjRZtFnJOtZnxhfpgU5ihZFAonRK608/BQztCAExIU0=";
-    stripRoot = false; # because it comes with a __MACOSX directory
+    url = "https://github.com/crozynski/comicneue/releases/download/${version}/comicneue-master.zip";
+    hash = "sha256-Xkw+Yd36ffptKsS8RSEP9BPX6eQI7TZn2NgU49rdo80=";
   };
 
   installPhase = ''
     mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
-    cp -v ${pname}-${version}/{FONTLOG,OFL-FAQ,OFL}.txt $out/share/doc/
-    cp -v ${pname}-${version}/Booklet-ComicNeue.pdf $out/share/doc/
-    cp -v ${pname}-${version}/OTF/ComicNeue-Angular/*.otf $out/share/fonts/opentype
-    cp -v ${pname}-${version}/OTF/ComicNeue/*.otf $out/share/fonts/opentype
-    cp -v ${pname}-${version}/TTF/ComicNeue-Angular/*.ttf $out/share/fonts/truetype
-    cp -v ${pname}-${version}/TTF/ComicNeue/*.ttf $out/share/fonts/truetype
-    cp -v ${pname}-${version}/WebFonts/*.woff $out/share/fonts/WOFF
-    cp -v ${pname}-${version}/WebFonts/*.woff2 $out/share/fonts/WOFF2
+    cp -v {FONTLOG,OFL-FAQ,OFL}.txt $out/share/doc/
+    cp -v Booklet-ComicNeue.pdf $out/share/doc/
+    cp -v Fonts/OTF/ComicNeue-Angular/*.otf $out/share/fonts/opentype
+    cp -v Fonts/OTF/ComicNeue/*.otf $out/share/fonts/opentype
+    cp -v Fonts/TTF/ComicNeue-Angular/*.ttf $out/share/fonts/truetype
+    cp -v Fonts/TTF/ComicNeue/*.ttf $out/share/fonts/truetype
+    cp -v Fonts/WebFonts/*.woff $out/share/fonts/WOFF
+    cp -v Fonts/WebFonts/*.woff2 $out/share/fonts/WOFF2
   '';
 
   meta = with lib; {
