From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] pocket-casts: move to pkgs/by-name/
Date: Thu, 16 Jan 2025 14:36:41 +0000
Message-ID: <374317.patch.16d929612cea@nixpkgs.nixlore.dev>
In-Reply-To: <374317@nixpkgs.nixlore.dev>
References: <374317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374317/commits/16d929612cea33e9f6cde7c952545f332328a270
X-GitHub-Login: roomcays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7409d56c1d60920791ee3615867d8ab9a908be1d)
---
 .../audio/pocket-casts/default.nix            | 60 -------------------
 pkgs/by-name/po/pocket-casts/package.nix      | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 61 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/audio/pocket-casts/default.nix
 create mode 100644 pkgs/by-name/po/pocket-casts/package.nix

diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
deleted file mode 100644
index b34c5eed3d01..000000000000
--- a/pkgs/applications/audio/pocket-casts/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  makeDesktopItem,
-  copyDesktopItems,
-  makeWrapper,
-  electron,
-}:
-
-buildNpmPackage rec {
-  pname = "pocket-casts";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "felicianotech";
-    repo = "pocket-casts-desktop-app";
-    rev = "v${version}";
-    hash = "sha256-PwM9B2Qx4TxlcahQM/KEBTzWKc4cNrleDEYKg0m8bVE=";
-  };
-
-  npmDepsHash = "sha256-WPuXTcHCKrwepITGtZFCIwylVAdYlI3cNsuhqx1AEYI=";
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  dontNpmBuild = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      desktopName = "Pocket Casts";
-      genericName = "Podcasts Listener";
-      exec = "pocket-casts";
-      icon = "pocket-casts";
-      comment = meta.description;
-    })
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    makeWrapper
-  ];
-
-  postInstall = ''
-    install -Dm644 $out/lib/node_modules/pocket-casts/icon.png $out/share/pixmaps/pocket-casts.png
-    install -Dm644 $out/lib/node_modules/pocket-casts/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png
-
-    makeWrapper ${electron}/bin/electron $out/bin/pocket-casts \
-      --add-flags $out/lib/node_modules/pocket-casts/main.js
-  '';
-
-  meta = with lib; {
-    description = "Pocket Casts webapp, packaged for the Linux Desktop";
-    homepage = "https://github.com/felicianotech/pocket-casts-desktop-app";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yayayayaka ];
-    mainProgram = "pocket-casts";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
new file mode 100644
index 000000000000..b34c5eed3d01
--- /dev/null
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  electron,
+}:
+
+buildNpmPackage rec {
+  pname = "pocket-casts";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "felicianotech";
+    repo = "pocket-casts-desktop-app";
+    rev = "v${version}";
+    hash = "sha256-PwM9B2Qx4TxlcahQM/KEBTzWKc4cNrleDEYKg0m8bVE=";
+  };
+
+  npmDepsHash = "sha256-WPuXTcHCKrwepITGtZFCIwylVAdYlI3cNsuhqx1AEYI=";
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  dontNpmBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Pocket Casts";
+      genericName = "Podcasts Listener";
+      exec = "pocket-casts";
+      icon = "pocket-casts";
+      comment = meta.description;
+    })
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  postInstall = ''
+    install -Dm644 $out/lib/node_modules/pocket-casts/icon.png $out/share/pixmaps/pocket-casts.png
+    install -Dm644 $out/lib/node_modules/pocket-casts/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png
+
+    makeWrapper ${electron}/bin/electron $out/bin/pocket-casts \
+      --add-flags $out/lib/node_modules/pocket-casts/main.js
+  '';
+
+  meta = with lib; {
+    description = "Pocket Casts webapp, packaged for the Linux Desktop";
+    homepage = "https://github.com/felicianotech/pocket-casts-desktop-app";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yayayayaka ];
+    mainProgram = "pocket-casts";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08377de79cc1..2aa41ae79e3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2656,7 +2656,7 @@ with pkgs;
 
   patool = with python3Packages; toPythonApplication patool;
 
-  pocket-casts = callPackage ../applications/audio/pocket-casts {
+  pocket-casts = callPackage ../by-name/po/pocket-casts/package.nix {
     electron = electron_32;
   };
 
