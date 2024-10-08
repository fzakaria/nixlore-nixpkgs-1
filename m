From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pin electron 27 until upstream is updated
Date: Tue, 08 Oct 2024 14:51:07 +0000
Message-ID: <347293.patch.49c56d305761@nixpkgs.nixlore.dev>
In-Reply-To: <347293@nixpkgs.nixlore.dev>
References: <347293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347293/commits/49c56d3057619e07870d88f84169b126292ceac7
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq/package.nix | 53 ++++++++++++++++--------------
 1 file changed, 28 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index 06fc0d3fd0a3..c99e04a36bf6 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -4,16 +4,17 @@
 , appimageTools
 , unzip
 , makeWrapper
-# Notice: graphs will not sync without matching upstream's major electron version
-#         the specific electron version is set at top-level file to preserve override interface.
-#         whenever updating this package also sync electron version at top-level file.
-, electron
+  # Notice: graphs will not sync without matching upstream's major electron version
+  #         the specific electron version is set at top-level file to preserve override interface.
+  #         whenever updating this package also sync electron version at top-level file.
+, electron_27
 , autoPatchelfHook
 , git
 , nix-update-script
 }:
 
-stdenv.mkDerivation (finalAttrs: let
+stdenv.mkDerivation (finalAttrs:
+let
   inherit (finalAttrs) pname version src;
   inherit (stdenv.hostPlatform) system;
   selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
@@ -27,7 +28,8 @@ stdenv.mkDerivation (finalAttrs: let
     x86_64-darwin = "sha256-0i9ozqBSeV/y8v+YEmQkbY0V6JHOv6tKub4O5Fdx2fQ=";
     aarch64-darwin = "sha256-Uvv96XWxpFj14wPH0DwPT+mlf3Z2dy1g/z8iBt5Te7Q=";
   };
-in {
+in
+{
   pname = "logseq";
   version = "0.10.9";
   src = fetchurl {
@@ -48,27 +50,28 @@ in {
   installPhase = ''
     runHook preInstall
   '' + lib.optionalString stdenv.hostPlatform.isLinux (
-  let
-   appimageContents = appimageTools.extract { inherit pname src version; };
-  in
-  ''
-    mkdir -p $out/bin $out/share/logseq $out/share/applications
-    cp -a ${appimageContents}/{locales,resources} $out/share/logseq
-    cp -a ${appimageContents}/Logseq.desktop $out/share/applications/logseq.desktop
+    let
+      appimageContents = appimageTools.extract { inherit pname src version; };
+    in
+    ''
+      mkdir -p $out/bin $out/share/logseq $out/share/applications
+      cp -a ${appimageContents}/{locales,resources} $out/share/logseq
+      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/logseq.desktop
 
-    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
-    chmod +w -R $out/share/logseq/resources/app/node_modules/dugite/git
-    chmod +w $out/share/logseq/resources/app/node_modules/dugite
-    rm -rf $out/share/logseq/resources/app/node_modules/dugite/git
-    chmod -w $out/share/logseq/resources/app/node_modules/dugite
+      # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
+      chmod +w -R $out/share/logseq/resources/app/node_modules/dugite/git
+      chmod +w $out/share/logseq/resources/app/node_modules/dugite
+      rm -rf $out/share/logseq/resources/app/node_modules/dugite/git
+      chmod -w $out/share/logseq/resources/app/node_modules/dugite
 
-    mkdir -p $out/share/pixmaps
-    ln -s $out/share/logseq/resources/app/icons/logseq.png $out/share/pixmaps/logseq.png
+      mkdir -p $out/share/pixmaps
+      ln -s $out/share/logseq/resources/app/icons/logseq.png $out/share/pixmaps/logseq.png
 
-    substituteInPlace $out/share/applications/logseq.desktop \
-      --replace Exec=Logseq Exec=logseq \
-      --replace Icon=Logseq Icon=logseq
-  '') + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace $out/share/applications/logseq.desktop \
+        --replace Exec=Logseq Exec=logseq \
+        --replace Icon=Logseq Icon=logseq
+    ''
+  ) + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications/Logseq.app,bin}
     cp -R . $out/Applications/Logseq.app
     makeWrapper $out/Applications/Logseq.app/Contents/MacOS/Logseq $out/bin/logseq
@@ -78,7 +81,7 @@ in {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
-    makeWrapper ${electron}/bin/electron $out/bin/logseq \
+    makeWrapper ${electron_27}/bin/electron $out/bin/logseq \
       --set "LOCAL_GIT_DIRECTORY" ${git} \
       --add-flags $out/share/logseq/resources/app \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
