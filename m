From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zita-resampler: 1.8.0 -> 1.11.2
Date: Wed, 04 Jun 2025 06:15:35 +0000
Message-ID: <413806.patch.45e224b8d7e4@nixpkgs.nixlore.dev>
In-Reply-To: <413806@nixpkgs.nixlore.dev>
References: <413806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413806/commits/45e224b8d7e48ceb3babe29bafe2701466b2e9d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zita-resampler/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zi/zita-resampler/package.nix b/pkgs/by-name/zi/zita-resampler/package.nix
index 3f812c470350..274080edc871 100644
--- a/pkgs/by-name/zi/zita-resampler/package.nix
+++ b/pkgs/by-name/zi/zita-resampler/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zita-resampler";
-  version = "1.8.0";
+  version = "1.11.2";
 
   src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-5XRPI8VN0Vs/eDpoe9h57uKmkKRUWhW0nEzwN6pGSqI=";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-resampler-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qlxU5pYGmvJvPx/tSpYxE8wSN83f1XrlhCq8sazVSSw=";
   };
 
   makeFlags = [
@@ -21,24 +21,17 @@ stdenv.mkDerivation rec {
   postPatch =
     ''
       cd source
-      substituteInPlace Makefile \
-        --replace 'ldconfig' ""
     ''
     + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
       substituteInPlace Makefile \
-        --replace '-DENABLE_SSE2' ""
+        --replace-fail '-DENABLE_SSE2' ""
     '';
 
-  fixupPhase = ''
-    ln -s $out/lib/libzita-resampler.so.$version $out/lib/libzita-resampler.so.1
-  '';
-
   meta = {
     description = "Resample library by Fons Adriaensen";
-    version = version;
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/index.html";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
   };
-}
+})
