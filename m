From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] affine-bin: rename affine to affine-bin
Date: Fri, 22 Nov 2024 14:49:52 +0000
Message-ID: <358160.patch.a17c823d401e@nixpkgs.nixlore.dev>
In-Reply-To: <358160@nixpkgs.nixlore.dev>
References: <358160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358160/commits/a17c823d401ea8acf7c4c1f65d3bec90a21e6f03
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine-bin/package.nix | 75 ++++++++++++++++++++++++++
 pkgs/by-name/af/affine/package.nix     | 75 --------------------------
 2 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/af/affine-bin/package.nix
 delete mode 100644 pkgs/by-name/af/affine/package.nix

diff --git a/pkgs/by-name/af/affine-bin/package.nix b/pkgs/by-name/af/affine-bin/package.nix
new file mode 100644
index 000000000000..6a47b5664f26
--- /dev/null
+++ b/pkgs/by-name/af/affine-bin/package.nix
@@ -0,0 +1,75 @@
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
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/toeverything/AFFiNE/v${finalAttrs.version}/packages/frontend/core/public/favicon-192.png";
+      hash = "sha256-smZ5W7fy3TK3bvjwV4i71j2lVmKSZcyhMhcWfPxNnN4=";
+    };
+  in
+  {
+    pname = "affine-bin";
+    version = "0.17.5";
+    src = fetchurl {
+      url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
+      hash = "sha256-lK5DDI9CKRneY4AwMI4r1qlGyYtQG4Xi8Ys4I3jawTk=";
+    };
+    nativeBuildInputs = [
+      copyDesktopItems
+      makeWrapper
+      unzip
+    ];
+    postInstall = ''
+      mkdir -p $out/lib
+      cp -r ./resources/* -t $out/lib/
+      mkdir -p $out/share/doc/affine/
+      cp LICENSE* $out/share/doc/affine/
+      install -Dm644 ${icon} $out/share/pixmaps/affine.png
+      makeWrapper "${electron}/bin/electron" $out/bin/affine \
+        --inherit-argv0 \
+        --add-flags $out/lib/app.asar \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
+    '';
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
+    meta = {
+      description = "Workspace with fully merged docs, whiteboards and databases";
+      longDescription = ''
+        AFFiNE is an open-source, all-in-one workspace and an operating
+        system for all the building blocks that assemble your knowledge
+        base and much more -- wiki, knowledge management, presentation
+        and digital assets
+      '';
+      homepage = "https://affine.pro/";
+      downloadPage = "https://affine.pro/download";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        richar
+        redyf
+      ];
+      mainProgram = "affine";
+      platforms = [ "x86_64-linux" ];
+    };
+  }
+)
diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
deleted file mode 100644
index f66da1181d10..000000000000
--- a/pkgs/by-name/af/affine/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  fetchurl,
-  stdenvNoCC,
-  copyDesktopItems,
-  makeDesktopItem,
-  makeWrapper,
-  unzip,
-  electron,
-  commandLineArgs ? "",
-}:
-
-stdenvNoCC.mkDerivation (
-  finalAttrs:
-  let
-    icon = fetchurl {
-      url = "https://raw.githubusercontent.com/toeverything/AFFiNE/v${finalAttrs.version}/packages/frontend/core/public/favicon-192.png";
-      hash = "sha256-smZ5W7fy3TK3bvjwV4i71j2lVmKSZcyhMhcWfPxNnN4=";
-    };
-  in
-  {
-    pname = "affine";
-    version = "0.17.5";
-    src = fetchurl {
-      url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
-      hash = "sha256-lK5DDI9CKRneY4AwMI4r1qlGyYtQG4Xi8Ys4I3jawTk=";
-    };
-    nativeBuildInputs = [
-      copyDesktopItems
-      makeWrapper
-      unzip
-    ];
-    postInstall = ''
-      mkdir -p $out/lib
-      cp -r ./resources/* -t $out/lib/
-      mkdir -p $out/share/doc/affine/
-      cp LICENSE* $out/share/doc/affine/
-      install -Dm644 ${icon} $out/share/pixmaps/affine.png
-      makeWrapper "${electron}/bin/electron" $out/bin/affine \
-        --inherit-argv0 \
-        --add-flags $out/lib/app.asar \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
-    '';
-    desktopItems = [
-      (makeDesktopItem {
-        name = "affine";
-        desktopName = "AFFiNE";
-        exec = "affine %U";
-        terminal = false;
-        icon = "affine";
-        startupWMClass = "affine";
-        categories = [ "Utility" ];
-      })
-    ];
-    meta = {
-      description = "Workspace with fully merged docs, whiteboards and databases";
-      longDescription = ''
-        AFFiNE is an open-source, all-in-one workspace and an operating
-        system for all the building blocks that assemble your knowledge
-        base and much more -- wiki, knowledge management, presentation
-        and digital assets
-      '';
-      homepage = "https://affine.pro/";
-      downloadPage = "https://affine.pro/download";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        richar
-        redyf
-      ];
-      mainProgram = "affine";
-      platforms = [ "x86_64-linux" ];
-    };
-  }
-)
