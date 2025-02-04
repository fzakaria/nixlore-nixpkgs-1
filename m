From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doomrunner: move to by-name
Date: Tue, 04 Feb 2025 00:37:48 +0000
Message-ID: <379213.patch.83f30e8ab718@nixpkgs.nixlore.dev>
In-Reply-To: <379213@nixpkgs.nixlore.dev>
References: <379213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379213/commits/83f30e8ab718a8ba6fa3728838e31baac845a79d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomrunner/package.nix       | 66 ++++++++++++++++++++
 pkgs/games/doom-ports/doomrunner/default.nix | 66 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/do/doomrunner/package.nix
 delete mode 100644 pkgs/games/doom-ports/doomrunner/default.nix

diff --git a/pkgs/by-name/do/doomrunner/package.nix b/pkgs/by-name/do/doomrunner/package.nix
new file mode 100644
index 000000000000..c61055e190ab
--- /dev/null
+++ b/pkgs/by-name/do/doomrunner/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  qtbase,
+  qmake,
+  makeDesktopItem,
+  wrapQtAppsHook,
+  imagemagick,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doomrunner";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "Youda008";
+    repo = "DoomRunner";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NpNhl3cGXpxI8Qu4l8PjojCCXCZdGBEkBzz5XxLm/mY=";
+  };
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    imagemagick
+  ];
+
+  makeFlags = [
+    "INSTALL_ROOT=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/{bin,share/applications}
+    install -Dm755 $out/usr/bin/DoomRunner $out/bin/DoomRunner
+
+    for size in 16 24 32 48 64 128; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -background none -resize "$size"x"$size" $PWD/Resources/DoomRunner.ico -flatten $out/share/icons/hicolor/"$size"x"$size"/apps/DoomRunner.png
+    done;
+
+    install -m 444 -D "$desktopItem/share/applications/"* -t $out/share/applications/
+    rm -rf $out/usr
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "DoomRunner";
+    desktopName = "DoomRunner";
+    comment = "Preset-oriented graphical launcher of ZDoom and derivatives";
+    categories = [ "Game" ];
+    icon = "DoomRunner";
+    type = "Application";
+    exec = "DoomRunner";
+  };
+
+  meta = with lib; {
+    description = "Graphical launcher of ZDoom and derivatives";
+    mainProgram = "DoomRunner";
+    homepage = "https://github.com/Youda008/DoomRunner/";
+    changelog = "https://github.com/Youda008/DoomRunner/blob/${finalAttrs.src.rev}/changelog.txt";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ keenanweaver ];
+  };
+})
diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
deleted file mode 100644
index c61055e190ab..000000000000
--- a/pkgs/games/doom-ports/doomrunner/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  qtbase,
-  qmake,
-  makeDesktopItem,
-  wrapQtAppsHook,
-  imagemagick,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "doomrunner";
-  version = "1.8.3";
-
-  src = fetchFromGitHub {
-    owner = "Youda008";
-    repo = "DoomRunner";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NpNhl3cGXpxI8Qu4l8PjojCCXCZdGBEkBzz5XxLm/mY=";
-  };
-
-  buildInputs = [ qtbase ];
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-    imagemagick
-  ];
-
-  makeFlags = [
-    "INSTALL_ROOT=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/{bin,share/applications}
-    install -Dm755 $out/usr/bin/DoomRunner $out/bin/DoomRunner
-
-    for size in 16 24 32 48 64 128; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert -background none -resize "$size"x"$size" $PWD/Resources/DoomRunner.ico -flatten $out/share/icons/hicolor/"$size"x"$size"/apps/DoomRunner.png
-    done;
-
-    install -m 444 -D "$desktopItem/share/applications/"* -t $out/share/applications/
-    rm -rf $out/usr
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = "DoomRunner";
-    desktopName = "DoomRunner";
-    comment = "Preset-oriented graphical launcher of ZDoom and derivatives";
-    categories = [ "Game" ];
-    icon = "DoomRunner";
-    type = "Application";
-    exec = "DoomRunner";
-  };
-
-  meta = with lib; {
-    description = "Graphical launcher of ZDoom and derivatives";
-    mainProgram = "DoomRunner";
-    homepage = "https://github.com/Youda008/DoomRunner/";
-    changelog = "https://github.com/Youda008/DoomRunner/blob/${finalAttrs.src.rev}/changelog.txt";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ keenanweaver ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b27d548a1a4..4afc00c1e261 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16091,8 +16091,6 @@ with pkgs;
 
   doomseeker = qt5.callPackage ../games/doom-ports/doomseeker { };
 
-  doomrunner = qt5.callPackage ../games/doom-ports/doomrunner { };
-
   enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
 
   slade = callPackage ../games/doom-ports/slade {
