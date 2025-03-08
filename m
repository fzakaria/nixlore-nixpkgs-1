From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stardust: refactor
Date: Sat, 08 Mar 2025 16:52:43 +0000
Message-ID: <388247.patch.8ed482e48b98@nixpkgs.nixlore.dev>
In-Reply-To: <388247@nixpkgs.nixlore.dev>
References: <388247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388247/commits/8ed482e48b984abbd179902e57de5c1611693b35
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust/package.nix | 34 ++++++++++++++++------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 081e5686aa98..f53096c5fc4d 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -5,8 +5,7 @@
   zlib,
   libtiff,
   libxml2,
-  SDL,
-  xorgproto,
+  SDL_compat,
   libX11,
   libXi,
   libXmu,
@@ -15,21 +14,27 @@
   libGL,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "stardust";
   version = "0.1.13";
 
   src = fetchurl {
-    url = "http://iwar.free.fr/IMG/gz/${pname}-${version}.tar.gz";
-    sha256 = "19rs9lz5y5g2yiq1cw0j05b11digw40gar6rw8iqc7bk3s8355xp";
+    url = "http://iwar.free.fr/spip/IMG/gz/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-t5cykB5zHYYj4tlk9QDhL7YQVgEScBZw9OIVXz5NOqc=";
   };
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    SDL_compat
+    libxml2
+  ];
   buildInputs = [
     zlib
     libtiff
     libxml2
-    SDL
-    xorgproto
+    SDL_compat
     libX11
     libXi
     libXmu
@@ -40,20 +45,21 @@ stdenv.mkDerivation rec {
 
   patches = [ ./pointer-fix.patch ];
 
-  installFlags = [ "bindir=\${out}/bin" ];
+  installFlags = [ "bindir=${placeholder "out"}/bin" ];
 
   hardeningDisable = [ "format" ];
 
   postConfigure = ''
     substituteInPlace config.h \
-      --replace '#define PACKAGE ""' '#define PACKAGE "stardust"'
+      --replace-fail '#define PACKAGE ""' '#define PACKAGE "stardust"'
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Space flight simulator";
+    homepage = "http://iwar.free.fr/spip/rubrique2.html";
     mainProgram = "stardust";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
   };
-}
+})
