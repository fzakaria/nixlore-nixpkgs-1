From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.bin.dvisvgm: compile with ttfautohint
Date: Tue, 12 Nov 2024 21:13:18 +0000
Message-ID: <355525.patch.605a5e146b6e@nixpkgs.nixlore.dev>
In-Reply-To: <355525@nixpkgs.nixlore.dev>
References: <355525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355525/commits/605a5e146b6e8ab4010c7f7bcd8713d5a527452e
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index c65aceae112b..99f807593319 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, fetchpatch, buildPackages
 , texlive
 , zlib, libiconv, libpng, libX11
-, freetype, gd, libXaw, icu, ghostscript, libXpm, libXmu, libXext
+, freetype, ttfautohint, gd, libXaw, icu, ghostscript, libXpm, libXmu, libXext
 , perl, perlPackages, python3Packages, pkg-config, cmake, ninja
 , libpaper, graphite2, zziplib, harfbuzz, potrace, gmp, mpfr, mupdf-headless
 , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash
@@ -355,6 +355,7 @@ dvisvgm = stdenv.mkDerivation rec {
 
   configureFlags = [
     "--disable-manpage" # man pages are provided by the doc container
+    "--with-ttfautohint"
   ];
 
   # PDF handling requires mutool (from mupdf) since Ghostscript 10.01
@@ -364,7 +365,7 @@ dvisvgm = stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ core brotli ghostscript zlib freetype woff2 potrace xxHash mupdf-headless ];
+  buildInputs = [ core brotli ghostscript zlib freetype ttfautohint woff2 potrace xxHash mupdf-headless ];
 
   enableParallelBuilding = true;
 };
