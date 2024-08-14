From: "elythh" <gwen@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] affine: format
Date: Wed, 14 Aug 2024 17:32:42 +0000
Message-ID: <334672.patch.15802f8649b3@nixpkgs.nixlore.dev>
In-Reply-To: <334672@nixpkgs.nixlore.dev>
References: <334672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334672/commits/15802f8649b3f12cb3edf49d486dabd17a3f9317
X-GitHub-Login: elythh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine/package.nix | 131 +++++++++++++++--------------
 1 file changed, 70 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index 91ab6fa6727d..899863c09b50 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -1,66 +1,75 @@
-{ lib
-, fetchurl
-, stdenvNoCC
-, copyDesktopItems
-, makeDesktopItem
-, makeWrapper
-, unzip
-, electron
-, commandLineArgs ? ""
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  unzip,
+  electron,
+  commandLineArgs ? "",
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: let
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/toeverything/AFFiNE/v${finalAttrs.version}/packages/frontend/core/public/favicon-192.png";
-    hash = "sha256-smZ5W7fy3TK3bvjwV4i71j2lVmKSZcyhMhcWfPxNnN4=";
-  };
-in {
-  pname = "affine";
-  src = fetchurl {
-    url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
-  };
-  nativeBuildInputs = [
-    copyDesktopItems
-    makeWrapper
-    unzip
-  ];
-  postInstall = ''
-    mkdir -p $out/lib
-    cp -r ./resources/* -t $out/lib/
-    cp LICENSE* $out/
-    install -Dm644 ${icon} $out/share/pixmaps/affine.png
-    makeWrapper "${electron}/bin/electron" $out/bin/affine \
-      --inherit-argv0 \
-      --add-flags $out/lib/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
-  '';
-  desktopItems = [
-    (makeDesktopItem {
-      name = "affine";
-      desktopName = "AFFiNE";
-      exec = "affine %U";
-      terminal = false;
-      icon = "affine";
-      startupWMClass = "affine";
-      categories = ["Utility"];
-    })
-  ];
-  meta = with lib; {
-    description = "Workspace with fully merged docs, whiteboards and databases";
-    longDescription = ''
-      AFFiNE is an open-source, all-in-one workspace and an operating
-      system for all the building blocks that assemble your knowledge
-      base and much more -- wiki, knowledge management, presentation
-      and digital assets
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/toeverything/AFFiNE/v${finalAttrs.version}/packages/frontend/core/public/favicon-192.png";
+      hash = "sha256-smZ5W7fy3TK3bvjwV4i71j2lVmKSZcyhMhcWfPxNnN4=";
+    };
+  in
+  {
+    pname = "affine";
     version = "0.16.3";
+    src = fetchurl {
+      url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
       hash = "sha256-D76M++GyVIz/zF8gq/T7gdHUhczAheuSdpd5bfOKWDs=";
+    };
+    nativeBuildInputs = [
+      copyDesktopItems
+      makeWrapper
+      unzip
+    ];
+    postInstall = ''
+      mkdir -p $out/lib
+      cp -r ./resources/* -t $out/lib/
+      cp LICENSE* $out/
+      install -Dm644 ${icon} $out/share/pixmaps/affine.png
+      makeWrapper "${electron}/bin/electron" $out/bin/affine \
+        --inherit-argv0 \
+        --add-flags $out/lib/app.asar \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
     '';
-    homepage = "https://affine.pro/";
-    downloadPage = "https://affine.pro/download";
-    license = licenses.mit;
-    maintainers = with maintainers; [richar redyf];
-    mainProgram = "affine";
-    platforms = ["x86_64-linux"];
-  };
-})
+    desktopItems = [
+      (makeDesktopItem {
+        name = "affine";
+        desktopName = "AFFiNE";
+        exec = "affine %U";
+        terminal = false;
+        icon = "affine";
+        startupWMClass = "affine";
+        categories = [ "Utility" ];
+      })
+    ];
+    meta = with lib; {
+      description = "Workspace with fully merged docs, whiteboards and databases";
+      longDescription = ''
+        AFFiNE is an open-source, all-in-one workspace and an operating
+        system for all the building blocks that assemble your knowledge
+        base and much more -- wiki, knowledge management, presentation
+        and digital assets
+      '';
+      homepage = "https://affine.pro/";
+      downloadPage = "https://affine.pro/download";
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        elythh
+        richar
+        redyf
+      ];
+      mainProgram = "affine";
+      platforms = [ "x86_64-linux" ];
+    };
+  }
+)
