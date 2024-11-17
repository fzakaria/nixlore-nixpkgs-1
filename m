From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] icestudio: small improvements
Date: Sun, 17 Nov 2024 18:09:21 +0000
Message-ID: <356775.patch.eb75fdda4210@nixpkgs.nixlore.dev>
In-Reply-To: <356775@nixpkgs.nixlore.dev>
References: <356775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356775/commits/eb75fdda4210a9d57d1abb1da97c2a206ffbfd44
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 62 +++++++++++++++++++--------
 1 file changed, 44 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 11b484dec191..d46b0e167ca8 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  fetchurl,
   fetchFromGitHub,
   buildNpmPackage,
-  nwjs,
+  makeDesktopItem,
   makeWrapper,
+
+  nwjs,
   python3,
-  fetchurl,
 }:
 
 let
@@ -27,17 +29,27 @@ let
   app = buildNpmPackage {
     pname = "icestudio-app";
     inherit version src;
-    sourceRoot = "${src.name}/app";
     npmDepsHash = "sha256-gfkLW8OaCpaq5KHBhttqMTQPfhUCs22ii6UvNxqWnsQ=";
+    sourceRoot = "${src.name}/app";
     dontNpmBuild = true;
     installPhase = ''
       cp -r . $out
     '';
   };
+
+  desktopItem = makeDesktopItem {
+    desktopName = "Icestudio";
+    comment = "Visual editor for open FPGA boards";
+    name = "icestudio";
+    exec = "icestudio";
+    icon = "icestudio";
+    terminal = false;
+    categories = [ "Development" ];
+  };
 in
 buildNpmPackage rec {
-  inherit version src;
   pname = "icestudio";
+  inherit version src;
   npmDepsHash = "sha256-K90zgKHqNEvjjM20YaXa24J0dGA2MESNvzvsr31AR2Y=";
   npmFlags = [
     # Use the legacy dependency resolution, with less strict version
@@ -50,33 +62,44 @@ buildNpmPackage rec {
   ];
 
   buildPhase = ''
-    # step 1: Copy the `app` derivation into the folder expected for grunt
+    runHook preBuild
+
+    # Copy the `app` derivation into the folder expected for grunt
     cp -r ${app}/* app
 
-    # step 2: Copy the cached `collection` derivation into the cache location
-    # so that grunt avoids downloading it
+    # Copy the cached `collection` derivation into the cache location so that
+    # grunt avoids downloading it
     install -m444 -D ${collection} cache/collection/collection-default.zip
 
     ./node_modules/.bin/grunt getcollection
 
-    # step 3: use grunt to distribute package
+    # Use grunt to distribute package
     # TODO: support aarch64
     ./node_modules/.bin/grunt dist \
         --platform=none    `# skip platform-specific steps` \
         --dont-build-nwjs  `# use the nwjs package shipped by Nix` \
         --dont-clean-tmp   `# skip cleaning the tmp folder as we'll use it in $out`
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     cp -r dist/tmp $out
-    mkdir -p $out/share/applications
-    cp res/AppImage/icestudio.AppDir/Icestudio.desktop $out/share/applications/
-    substituteInPlace $out/share/applications/Icestudio.desktop \
-      --replace-fail "/usr/bin/icestudio" "$out/bin/icestudio"
+
+    for size in 16 32 64 128 256; do
+      install -Dm644 docs/resources/icons/"$size"x"$size"/apps/icon.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/icestudio.png
+    done
+
+    install -Dm644 ${desktopItem}/share/applications/icestudio.desktop -t $out/share/applications
+
     makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
         --add-flags $out \
         --prefix PATH : "${python3}/bin"
 
+    runHook postInstall
   '';
 
   nativeBuildInputs = [ makeWrapper ];
@@ -87,12 +110,15 @@ buildNpmPackage rec {
     description = "Visual editor for open FPGA boards";
     homepage = "https://github.com/FPGAwars/icestudio/";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      kiike
-      jleightcap
-      rcoeurjoly
-      amerino
-    ];
+    maintainers =
+      with lib.maintainers;
+      [
+        kiike
+        jleightcap
+        rcoeurjoly
+        amerino
+      ]
+      ++ [ lib.teams.ngi ];
     mainProgram = "icestudio";
     platforms = lib.platforms.linux;
   };
