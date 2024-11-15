From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texturepacker: migrate to pkgs/by-name
Date: Fri, 15 Nov 2024 21:15:39 +0000
Message-ID: <356284.patch.3738bfbeffd5@nixpkgs.nixlore.dev>
In-Reply-To: <356284@nixpkgs.nixlore.dev>
References: <356284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356284/commits/3738bfbeffd52759653dd64eecf98f178ed02b32
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e393fe8e343a2424917f05dc2e357f7987d37d6e)
---
 .../graphics/texturepacker/default.nix        | 49 -------------------
 pkgs/by-name/te/texturepacker/package.nix     | 47 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/graphics/texturepacker/default.nix
 create mode 100644 pkgs/by-name/te/texturepacker/package.nix

diff --git a/pkgs/applications/graphics/texturepacker/default.nix b/pkgs/applications/graphics/texturepacker/default.nix
deleted file mode 100644
index 37f07e9657a2..000000000000
--- a/pkgs/applications/graphics/texturepacker/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, dpkg
-, autoPatchelfHook
-, wrapQtAppsHook
-, qtbase
-, qtdeclarative
-, qtsvg
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "texturepacker";
-  version = "7.4.0";
-
-  src = fetchurl {
-    url = "https://www.codeandweb.com/download/texturepacker/${finalAttrs.version}/TexturePacker-${finalAttrs.version}.deb";
-    hash = "sha256-v+azjIIscmp72WB3gki0CKb+z+FYsuJxIx9jvdfs+qM=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qtsvg
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/lib
-    cp usr/lib/texturepacker/{libGrantlee_Templates.so.5,libHQX.so.1.0.0,libPVRTexLib.so} $out/lib
-    cp usr/lib/texturepacker/TexturePacker $out/bin
-    cp -r usr/share $out
-  '';
-
-  meta = {
-    changelog = "https://www.codeandweb.com/texturepacker/download";
-    description = "Sprite sheet creator and game graphics optimizer";
-    homepage = "https://www.codeandweb.com/texturepacker";
-    license = lib.licenses.unfree;
-    mainProgram = "TexturePacker";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/te/texturepacker/package.nix b/pkgs/by-name/te/texturepacker/package.nix
new file mode 100644
index 000000000000..902f9e5f27e6
--- /dev/null
+++ b/pkgs/by-name/te/texturepacker/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "texturepacker";
+  version = "7.4.0";
+
+  src = fetchurl {
+    url = "https://www.codeandweb.com/download/texturepacker/${finalAttrs.version}/TexturePacker-${finalAttrs.version}.deb";
+    hash = "sha256-v+azjIIscmp72WB3gki0CKb+z+FYsuJxIx9jvdfs+qM=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+    cp usr/lib/texturepacker/{libGrantlee_Templates.so.5,libHQX.so.1.0.0,libPVRTexLib.so} $out/lib
+    cp usr/lib/texturepacker/TexturePacker $out/bin
+    cp -r usr/share $out
+  '';
+
+  meta = {
+    changelog = "https://www.codeandweb.com/texturepacker/download";
+    description = "Sprite sheet creator and game graphics optimizer";
+    homepage = "https://www.codeandweb.com/texturepacker";
+    license = lib.licenses.unfree;
+    mainProgram = "TexturePacker";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0519ee38b00f..4396881882da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16012,8 +16012,6 @@ with pkgs;
 
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects ;
 
-  texturepacker = qt6.callPackage ../applications/graphics/texturepacker { };
-
   inherit (callPackage ../applications/graphics/tesseract {
     inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics CoreVideo;
   })
