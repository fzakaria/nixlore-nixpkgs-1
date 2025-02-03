From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] code-cursor: add darwin support
Date: Mon, 03 Feb 2025 04:56:56 +0000
Message-ID: <379019.patch.8178414653c6@nixpkgs.nixlore.dev>
In-Reply-To: <379019@nixpkgs.nixlore.dev>
References: <379019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379019/commits/8178414653c688082626eb7d10280c434eda4a77
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Spaulding <aspauldingcode@gmail.com>
---
 pkgs/by-name/co/code-cursor/package.nix | 96 ++++++++++++++++---------
 1 file changed, 64 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 99c55ac802b4..f895e91a9973 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -5,11 +5,14 @@
   appimageTools,
   makeWrapper,
   writeScript,
+  undmg,
 }:
 let
   pname = "cursor";
   version = "0.45.8";
 
+  inherit (stdenvNoCC) hostPlatform;
+
   sources = {
     x86_64-linux = fetchurl {
       url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.8-build-250201b44xw1x2k-x86_64.AppImage";
@@ -19,50 +22,79 @@ let
       url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.8-build-250201b44xw1x2k-arm64.AppImage";
       hash = "sha256-GgPt9SvuCA9Hxm7nxm7mz0AvPKaLWCkYXO225taXnLA=";
     };
+    x86_64-darwin = fetchurl {
+      url = "https://download.todesktop.com/230313mzl4w4u92/Cursor%200.45.8%20-%20Build%20250201b44xw1x2k-x64.dmg";
+      hash = "sha256-UqwzgxBSZR0itCknKzBClEX3w9aFKFhGIiVUQNYDVEM=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://download.todesktop.com/230313mzl4w4u92/Cursor%200.45.8%20-%20Build%20250201b44xw1x2k-arm64.dmg";
+      hash = "sha256-AUW19xJFsrDGSUNE/bwkC2aN2QyaS+JKCjuxx//kbiI=";
+    };
   };
 
-  supportedPlatforms = [
-    "x86_64-linux"
-    "aarch64-linux"
-  ];
-
-  src = sources.${stdenvNoCC.hostPlatform.system};
+  source = sources.${hostPlatform.system};
 
+  # Linux -- build from AppImage
   appimageContents = appimageTools.extractType2 {
-    inherit version pname src;
+    inherit version pname;
+    src = source;
   };
 
-  wrappedAppImage = appimageTools.wrapType2 { inherit version pname src; };
-
-  appimageInstall = ''
-    runHook preInstall
-
-    mkdir -p $out/
-    cp -r bin $out/bin
+  wrappedAppimage = appimageTools.wrapType2 {
+    inherit version pname;
+    src = source;
+  };
 
-    mkdir -p $out/share/cursor
-    cp -a ${appimageContents}/locales $out/share/cursor
-    cp -a ${appimageContents}/resources $out/share/cursor
-    cp -a ${appimageContents}/usr/share/icons $out/share/
-    install -Dm 644 ${appimageContents}/cursor.desktop -t $out/share/applications/
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version;
 
-    substituteInPlace $out/share/applications/cursor.desktop --replace-fail "AppRun" "cursor"
+  src = if hostPlatform.isLinux then wrappedAppimage else source;
 
-    wrapProgram $out/bin/cursor \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
+  nativeBuildInputs =
+    lib.optionals hostPlatform.isLinux [ makeWrapper ]
+    ++ lib.optionals hostPlatform.isDarwin [ undmg ];
 
-    runHook postInstall
-  '';
+  sourceRoot = lib.optionalString hostPlatform.isDarwin ".";
 
-in
-stdenvNoCC.mkDerivation {
-  inherit pname version;
+  # Don't break code signing
+  dontUpdateAutotoolsGnuConfigScripts = hostPlatform.isDarwin;
+  dontConfigure = hostPlatform.isDarwin;
+  dontFixup = hostPlatform.isDarwin;
 
-  src = wrappedAppImage;
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
 
-  nativeBuildInputs = [ makeWrapper ];
+    ${lib.optionalString hostPlatform.isLinux ''
+      cp -r bin $out/bin
+      mkdir -p $out/share/cursor
+      cp -a ${appimageContents}/locales $out/share/cursor
+      cp -a ${appimageContents}/resources $out/share/cursor
+      cp -a ${appimageContents}/usr/share/icons $out/share/
+      install -Dm 644 ${appimageContents}/cursor.desktop -t $out/share/applications/
+
+      substituteInPlace $out/share/applications/cursor.desktop --replace-fail "AppRun" "cursor"
+
+      wrapProgram $out/bin/cursor \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
+    ''}
+
+    ${lib.optionalString hostPlatform.isDarwin ''
+      APP_DIR="$out/Applications"
+      CURSOR_APP="$APP_DIR/Cursor.app"
+      mkdir -p "$APP_DIR"
+      cp -Rp Cursor.app "$APP_DIR"
+      mkdir -p "$out/bin"
+      cat << EOF > "$out/bin/cursor"
+      #!${stdenvNoCC.shell}
+      open -na "$CURSOR_APP" --args "\$@"
+      EOF
+      chmod +x "$out/bin/cursor"
+    ''}
 
-  installPhase = appimageInstall;
+    runHook postInstall
+  '';
 
   passthru = {
     inherit sources;
@@ -79,7 +111,7 @@ stdenvNoCC.mkDerivation {
       currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
 
       if [[ "$version" != "$currentVersion" ]]; then
-        for platform in ${lib.escapeShellArgs supportedPlatforms}; do
+        for platform in "x86_64-linux" "aarch64-linux"; do
           if [ $platform = "x86_64-linux" ]; then
             url="$baseUrl/$linuxStem-x86_64.AppImage"
           elif [ $platform = "aarch64-linux" ]; then
@@ -106,7 +138,7 @@ stdenvNoCC.mkDerivation {
       sarahec
       aspauldingcode
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "cursor";
   };
 }
