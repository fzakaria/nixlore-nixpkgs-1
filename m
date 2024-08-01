From: "Aurelien Andreo" <aurelien.andreo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 10:00:36 +0000
Message-ID: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491/commits/2ff37bd463d4d79967faf819bc7d7a81b4bc5fa3
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: d-brasher <175485311+d-brasher@users.noreply.github.com>
Co-Authored-By: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
---
 pkgs/by-name/ma/material-maker/package.nix | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/ma/material-maker/package.nix

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
new file mode 100644
index 000000000000..a9218772318a
--- /dev/null
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  fetchurl,
+  nix-update-script,
+
+  # build deps
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  undmg,
+
+  # runtime deps
+  libGL,
+  libGLU,
+  libX11,
+  libXcursor,
+  libXext,
+  libXfixes,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  alsa-lib,
+  libpulseaudio,
+  udev,
+}:
+let
+  toUnderscore = v: lib.replaceStrings [ "." ] [ "_" ] v;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "material-maker";
+  version = "1.3";
+
+  src =
+    if stdenvNoCC.isLinux && stdenvNoCC.isx86_64 then
+      fetchzip {
+        url = "https://github.com/RodZill4/material-maker/releases/download/${finalAttrs.version}/material_maker_${toUnderscore finalAttrs.version}_linux.tar.gz";
+        hash = "sha256-WEu5gVfnswB5zYzu3leOL+hKOBzJbn48gHQKshlfOh4=";
+      }
+    else if stdenvNoCC.isDarwin then
+      fetchurl {
+        url = "https://github.com/RodZill4/material-maker/releases/download/${finalAttrs.version}/material_maker_${toUnderscore finalAttrs.version}.dmg";
+        hash = "sha256-D4jPQEOKws2JFczh0K55mR08jIBMU6jOFOm6TyFxnt8=";
+      }
+    else
+      throw "unsupported platform";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ] ++ lib.optionals stdenvNoCC.isDarwin [ undmg ];
+
+  sourceRoot = ".";
+
+  buildInputs = [
+    libGL
+    libGLU
+    libX11
+    libXcursor
+    libXext
+    libXfixes
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+  ];
+
+  desktopItems = makeDesktopItem {
+    name = "material-maker";
+    exec = "material-maker";
+    icon = "material-maker";
+    genericName = "Procedural texture generation and 3D model painting tool";
+    desktopName = "Material Maker";
+    comment = "Generate textures procedurally for use in PBR engines and paint 3D models";
+    terminal = false;
+    categories = [
+      "Graphics"
+      "3DGraphics"
+    ];
+    keywords = [
+      "material"
+      "textures"
+      "paint"
+      "3d"
+    ];
+  };
+
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + lib.optionalString stdenvNoCC.isLinux ''
+      install -D -m 755 $src/material_maker.x86_64 $out/opt/material-maker
+      install -D -m 644 $src/material_maker.pck $out/opt/material-maker.pck
+
+      cp -r $src/{library,nodes,environments,meshes,export} $out/opt
+
+      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/
+
+      mkdir -p $out/bin
+      ln -s $out/opt/material-maker $out/bin/material-maker
+
+      for output in $(getAllOutputNames); do
+        if [ "$output" == "doc" ]; then
+          cp -r $src/doc $out/share
+          ln -s $doc/share/doc $out/opt/doc
+        elif [ "$output" == "examples" ]; then
+          cp -r $src/examples $examples
+          ln -s $examples $out/opt/examples
+        fi
+      done
+    ''
+    + lib.optionalString stdenvNoCC.isDarwin ''
+      mkdir -p $out/Applications
+      cp -r ./material_maker.app $out/Applications
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  outputs = [
+    "out"
+    "doc"
+    "examples"
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    alsa-lib
+    libpulseaudio
+    udev
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://www.materialmaker.org/";
+    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aurreland ];
+    mainProgram = "material-maker";
+    outputsToInstall = [
+      "out"
+      "doc"
+      "examples"
+    ];
+  };
+})
