From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unifont: install bdf font
Date: Wed, 22 Jan 2025 20:50:56 +0000
Message-ID: <375929.patch.b2739281c048@nixpkgs.nixlore.dev>
In-Reply-To: <375929@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929/commits/b2739281c0484554b28bb2fcd55b7147747d88b5
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifont/package.nix | 30 +++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index eca11713c139..ba12316c0a2c 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -6,20 +6,25 @@
   libfaketime,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unifont";
   version = "16.0.02";
 
   otf = fetchurl {
-    url = "mirror://gnu/unifont/${pname}-${version}/${pname}-${version}.otf";
+    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.otf";
     hash = "sha256-3oI6EOZeIkOt56mK+CuC68a71c89CqPjjtTMzTa8qzM=";
   };
 
   pcf = fetchurl {
-    url = "mirror://gnu/unifont/${pname}-${version}/${pname}-${version}.pcf.gz";
+    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.pcf.gz";
     hash = "sha256-AqP+EZlNPNrx1L1dK2tglzXmgj4BdkroO3BOAuwvZA0=";
   };
 
+  bdf = fetchurl {
+    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.bdf.gz";
+    hash = "sha256-Uh8rkui2vU6hkM6gSaA53eNZpuLK6UWORdaWAI+mmX8=";
+  };
+
   nativeBuildInputs = [
     libfaketime
     xorg.fonttosfnt
@@ -29,22 +34,31 @@ stdenv.mkDerivation rec {
   dontUnpack = true;
 
   buildPhase = ''
+    runHook preBuild
+
     # convert pcf font to otb
     faketime -f "1970-01-01 00:00:01" \
-    fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "${pcf}"
+    fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "${finalAttrs.pcf}"
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     # install otb fonts
     install -m 644 -D unifont.otb "$out/share/fonts/unifont.otb"
     mkfontdir "$out/share/fonts"
 
-    # install pcf and otf fonts
-    install -m 644 -D ${pcf} $out/share/fonts/unifont.pcf.gz
-    install -m 644 -D ${otf} $out/share/fonts/opentype/unifont.otf
+    # install pcf, otf, and bdf fonts
+    install -m 644 -D ${finalAttrs.pcf} $out/share/fonts/unifont.pcf.gz
+    install -m 644 -D ${finalAttrs.otf} $out/share/fonts/opentype/unifont.otf
+    gunzip -c ${finalAttrs.bdf} > $out/share/fonts/unifont.bdf
     cd "$out/share/fonts"
     mkfontdir
     mkfontscale
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -56,4 +70,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.rycee ];
     platforms = platforms.all;
   };
-}
+})
