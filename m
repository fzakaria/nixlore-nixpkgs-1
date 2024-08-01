From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 17:42:15 +0000
Message-ID: <331491.c2263615235@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2263615235
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm correct, this should be enough to get the build working for darwin:

 support-darwin.patch
```diff
---
 pkgs/by-name/ma/material-maker/package.nix | 69 ++++++++++++++--------
 1 file changed, 43 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index ad2bb357a433..03faef297c85 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -23,19 +23,29 @@
   libXrender,
 }:
 let
+  pname = "material-maker";
   version = "1.3";
   versionUnderscore = "${lib.replaceStrings [ "." ] [ "_" ] version}";
+
+  sources = {
+    linux = fetchzip {
+      url = "https://github.com/RodZill4/${pname}/releases/download/${version}/material_maker_${versionUnderscore}_linux.tar.gz";
+      hash = "sha256-WEu5gVfnswB5zYzu3leOL+hKOBzJbn48gHQKshlfOh4=";
+    };
+    darwin = fetchzip {
+      url = "https://github.com/RodZill4/${pname}/releases/download/${version}/material_maker_${versionUnderscore}.dmg";
+      hash = "";
+    };
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "material-maker";
-  inherit version;
+  inherit pname version;
 
   src =
-    if stdenv.isLinux then
-      fetchzip {
-        url = "https://github.com/RodZill4/${finalAttrs.pname}/releases/download/${finalAttrs.version}/material_maker_${versionUnderscore}_linux.tar.gz";
-        hash = "sha256-WEu5gVfnswB5zYzu3leOL+hKOBzJbn48gHQKshlfOh4=";
-      }
+    if stdenv.isLinux && stdenv.isx86_64 then
+      sources.linux
+    else if stdenv.isDarwin then
+      sources.darwin
     else
       throw "unsupported platform";
 
@@ -73,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     keywords = [ "material" ];
   };
 
-  buildPhase = ''
+  buildPhase = lib.optionalString stdenv.isLinux ''
     runHook preBuild
 
     # Cannot create file '/homeless-shelter/.config/godot/projects/...'
@@ -88,29 +98,36 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m 755 $src/material_maker.x86_64 $out/libexec/material-maker
-    install -D -m 644 $src/material_maker.pck $out/libexec/material-maker.pck
-
-    for dir in examples library nodes doc environments meshes export; do
-      cp -R $src/$dir $out/libexec
-    done
-
-    install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/
-
-    mkdir -p $out/bin
-    ln -s $out/libexec/material-maker $out/bin/material-maker
-
-    runHook postInstall
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + lib.optionalString stdenv.isLinux ''
+      install -D -m 755 $src/material_maker.x86_64 $out/libexec/material-maker
+      install -D -m 644 $src/material_maker.pck $out/libexec/material-maker.pck
+
+      for dir in examples library nodes doc environments meshes export; do
+        cp -R $src/$dir $out/libexec
+      done
+
+      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/
+
+      mkdir -p $out/bin
+      ln -s $out/libexec/material-maker $out/bin/material-maker
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      mkdir -p $out/Applications
+      cp -R *.app $out/Applications
+    ''
+    + ''
+      runHook postInstall
+    '';
 
   meta = {
     homepage = "https://www.materialmaker.org/";
     description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
     license = lib.licenses.mit;
-    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;
+    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);
     maintainers = with lib.maintainers; [ aurreland ];
     mainProgram = "material-maker";
   };
-- 
2.45.2
```
Just write this to a file (`support-darwin.patch`, for example), then `git apply support-darwin.patch`.
