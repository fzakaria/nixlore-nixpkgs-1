From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weasis: add 3D rendering support
Date: Mon, 14 Apr 2025 01:22:49 +0000
Message-ID: <398482.patch.16abe4ceb388@nixpkgs.nixlore.dev>
In-Reply-To: <398482@nixpkgs.nixlore.dev>
References: <398482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398482/commits/16abe4ceb3882cda1c397df0a9b4a6d21d03e8b0
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A plain wrapProgram wouldn't work, most likely due to jpackage, so
makeWrapper is used and the program is moved to $out/opt/Weasis
---
 pkgs/by-name/we/weasis/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index f3c7fbdecbb8..0d4da70f7e97 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -6,6 +6,9 @@
   unzip,
   copyDesktopItems,
   makeDesktopItem,
+  makeBinaryWrapper,
+  libGL,
+  xorg,
 }:
 
 let
@@ -19,6 +22,14 @@ let
     "aarch64-darwin" = "macosx-aarch64";
   };
 
+  runtimeDeps = [
+    libGL
+  ]
+  ++ (with xorg; [
+    libX11
+    libXrender
+    libXxf86vm
+  ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "weasis";
@@ -33,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     copyDesktopItems
+    makeBinaryWrapper
   ]
   ++ lib.optional stdenv.isDarwin unzip;
 
@@ -69,9 +81,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
   ''
   + lib.optionalString stdenv.isLinux ''
-    mkdir -p $out/share/{applications,pixmaps}
-    mv weasis-${platform}-jdk${lib.versions.major jdk25.version}-${finalAttrs.version}/Weasis/* $out/
-    mv $out/lib/*.png $out/share/pixmaps/
+    mkdir -p $out/{bin,opt/Weasis,share/{applications,pixmaps}}
+
+    mv weasis-${platform}-jdk${lib.versions.major jdk25.version}-${finalAttrs.version}/Weasis/* $out/opt/Weasis
+    mv $out/opt/Weasis/lib/*.png $out/share/pixmaps/
+
+    for bin in $out/opt/Weasis/bin/*; do
+      makeWrapper $bin $out/bin/$(basename $bin) \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDeps}
+    done
   ''
   + lib.optionalString stdenv.isDarwin ''
     mkdir -p $out/Applications
