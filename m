From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rott-shareware: include shareware data
Date: Sun, 02 Mar 2025 20:59:01 +0000
Message-ID: <386473.patch.c0f8e318d77c@nixpkgs.nixlore.dev>
In-Reply-To: <386473@nixpkgs.nixlore.dev>
References: <386473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386473/commits/c0f8e318d77c0c3d9afdd095632282c47555a322
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rott/package.nix | 38 +++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
index a1b39f27c196..0a65dd4ae39e 100644
--- a/pkgs/by-name/ro/rott/package.nix
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -2,22 +2,41 @@
   stdenv,
   lib,
   fetchurl,
+  fetchzip,
   SDL_compat,
   SDL_mixer,
   makeDesktopItem,
   copyDesktopItems,
+  unzip,
   buildShareware ? false,
+  withSharewareData ? buildShareware,
 }:
+assert withSharewareData -> buildShareware;
+
+let
+  datadir = "share/data/rott-shareware/";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rott";
   version = "1.1.2";
 
-  src = fetchurl {
-    url = "https://icculus.org/rott/releases/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ECUW6MMS9rC79sYj4fAcv7vDFKzorf4fIB1HsVvZJ/8=";
-  };
+  __structuredAttrs = true;
+  srcs =
+    [
+      (fetchurl {
+        url = "https://icculus.org/rott/releases/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+        hash = "sha256-ECUW6MMS9rC79sYj4fAcv7vDFKzorf4fIB1HsVvZJ/8=";
+      })
+    ]
+    ++ lib.optional withSharewareData (fetchzip {
+      url = "http://icculus.org/rott/share/1rott13.zip";
+      hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
+      stripRoot = false;
+    });
+
+  sourceRoot = "rott-${finalAttrs.version}/rott";
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [ copyDesktopItems ] ++ lib.optional withSharewareData unzip;
 
   buildInputs = [
     SDL_compat
@@ -26,15 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  sourceRoot = "rott-${finalAttrs.version}/rott";
-
   makeFlags = [
     "SHAREWARE=${if buildShareware then "1" else "0"}"
+    ''EXTRACFLAGS=-DDATADIR=\"${if withSharewareData then "${placeholder "out"}/${datadir}" else ""}\"''
   ];
 
   installPhase = ''
     runHook preInstall
 
+    ${lib.optionalString withSharewareData ''
+      mkdir -p "$out/${datadir}"
+      unzip -d "$out/${datadir}" ../../source/ROTTSW13.SHR
+    ''}
     install -Dm755 -t $out/bin rott
 
     runHook postInstall
@@ -53,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SDL port of Rise of the Triad";
     mainProgram = "rott";
     homepage = "https://icculus.org/rott/";
-    license = lib.licenses.gpl2Plus;
+    license = with lib.licenses; [ gpl2Plus ] ++ lib.optional withSharewareData unfreeRedistributable;
     maintainers = with lib.maintainers; [ sander ];
     platforms = lib.platforms.all;
   };
