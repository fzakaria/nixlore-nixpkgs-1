From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] micropad: drop
Date: Mon, 24 Feb 2025 16:44:42 +0000
Message-ID: <384809.patch.621c33eaf59f@nixpkgs.nixlore.dev>
In-Reply-To: <384809@nixpkgs.nixlore.dev>
References: <384809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384809/commits/621c33eaf59f48ce8995a3a9fb4a234770cbf3e9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last updated in 2024-01 and using Electron 27 which went EOL in 2024-04.
---
 pkgs/applications/office/micropad/default.nix | 93 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 1 insertion(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/office/micropad/default.nix

diff --git a/pkgs/applications/office/micropad/default.nix b/pkgs/applications/office/micropad/default.nix
deleted file mode 100644
index 1dd3394e6327..000000000000
--- a/pkgs/applications/office/micropad/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  yarnBuildHook,
-  fetchzip,
-  makeWrapper,
-  makeDesktopItem,
-  electron,
-  desktopToDarwinBundle,
-  copyDesktopItems,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "micropad";
-  version = "4.5.1";
-
-  src = fetchFromGitHub {
-    owner = "MicroPad";
-    repo = "Micropad-Electron";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-z+g+FwmoX4Qqf+v4BVLCtfrXwGiAUFlPLQQhp2CMhLU=";
-  };
-
-  # This project can't be built from source currently, because Nixpkgs lacks
-  # ecosystem for https://bun.sh
-  micropad-core = fetchzip {
-    url = "https://github.com/MicroPad/MicroPad-Core/releases/download/v${finalAttrs.version}/micropad.tar.xz";
-    hash = "sha256-y13PVA/AKKsc5q7NDwZFasb7fOo+56IW8qbTbsm2WWc=";
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-ESYSHuHLNsn3EYKIe2p0kg142jyC0USB+Ef//oGeF08=";
-  };
-
-  nativeBuildInputs = [
-    yarnBuildHook
-    copyDesktopItems
-    makeWrapper
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  installPhase = ''
-    runHook preInstall
-
-    # resources
-    mkdir -p "$out/share/"
-    cp -r './deps/micropad' "$out/share/micropad"
-    ln -s '${finalAttrs.micropad-core}' "$out/share/micropad/core"
-    rm "$out/share/micropad/node_modules"
-    cp -r './node_modules' "$out/share/micropad"
-
-    # icons
-    for icon in $out/share/micropad/build/icons/*.png; do
-      mkdir -p "$out/share/icons/hicolor/$(basename $icon .png | sed -e 's/^icon-//')/apps"
-      ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png | sed -e 's/^icon-//')/apps/micropad.png"
-    done
-
-    # executable wrapper
-    makeWrapper '${electron}/bin/electron' "$out/bin/micropad" \
-      --add-flags "$out/share/micropad" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    runHook postInstall
-  '';
-
-  # Do not attempt generating a tarball for micropad again.
-  doDist = false;
-
-  # The desktop item properties should be kept in sync with data from upstream:
-  # https://github.com/MicroPad/MicroPad-Electron/blob/master/package.json
-  desktopItems = [
-    (makeDesktopItem {
-      name = "micropad";
-      exec = "micropad %u";
-      icon = "micropad";
-      desktopName = "µPad";
-      startupWMClass = "µPad";
-      comment = finalAttrs.meta.description;
-      categories = [ "Office" ];
-    })
-  ];
-
-  meta = {
-    description = "A powerful note-taking app that helps you organise + take notes without restrictions";
-    homepage = "https://getmicropad.com/";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ rhysmdnz ];
-    inherit (electron.meta) platforms;
-    mainProgram = "micropad";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ccd29144fd9f..2dd37b87998c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -945,6 +945,7 @@ mapAliases {
   mhwaveedit = throw "'mkwaveedit' has been removed due to lack of maintenance upstream. Consider using 'audacity' or 'tenacity' instead";
   microcodeAmd = microcode-amd; # Added 2024-09-08
   microcodeIntel = microcode-intel; # Added 2024-09-08
+  micropad = throw "micropad has been removed, since it was unmaintained and blocked the Electron 27 removal."; # Added 2025-02-24
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
   MIDIVisualizer = midivisualizer; # Added 2024-06-12
   mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c67c70da9a6..a1c9114df596 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2461,10 +2461,6 @@ with pkgs;
     jdk11 = jdk11_headless;
   };
 
-  micropad = callPackage ../applications/office/micropad {
-    electron = electron_27;
-  };
-
   mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
 
   mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
