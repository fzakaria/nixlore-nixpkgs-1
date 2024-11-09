From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trimage: migrate to pkgs/by-name
Date: Sat, 09 Nov 2024 21:52:26 +0000
Message-ID: <354864.patch.77cbf2a1b176@nixpkgs.nixlore.dev>
In-Reply-To: <354864@nixpkgs.nixlore.dev>
References: <354864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354864/commits/77cbf2a1b176be674f1d12ce1b1eb01f33ca102e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/trimage/default.nix | 69 ------------------
 pkgs/by-name/tr/trimage/package.nix           | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/applications/graphics/trimage/default.nix
 create mode 100644 pkgs/by-name/tr/trimage/package.nix

diff --git a/pkgs/applications/graphics/trimage/default.nix b/pkgs/applications/graphics/trimage/default.nix
deleted file mode 100644
index 6f38e22de14f..000000000000
--- a/pkgs/applications/graphics/trimage/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-
-, python3
-, installShellFiles
-, makeWrapper
-, wrapQtAppsHook
-
-, advancecomp
-, jpegoptim
-, optipng
-, pngcrush
-}:
-
-let
-  pythonEnv = python3.withPackages (ps: with ps; [ pyqt5 ]);
-  binPath = lib.makeBinPath [
-    advancecomp
-    jpegoptim
-    optipng
-    pngcrush
-  ];
-in
-stdenv.mkDerivation {
-  pname = "trimage";
-  version = "1.0.7-dev";
-
-  src = fetchFromGitHub {
-    owner = "Kilian";
-    repo = "Trimage";
-    rev = "ad74684272a31eee6af289cc59fd90fd962d2806";
-    hash = "sha256-jdcGGTqr3f3Xnp6thYmASQYiZh9nagLUTmlFnJ5Hqmc=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -R trimage $out
-
-    installManPage doc/trimage.1
-    install -Dm444 desktop/trimage.desktop -t $out/share/applications
-    install -Dm444 desktop/trimage.svg -t $out/share/icons/hicolor/scalable/apps
-
-    makeWrapper ${pythonEnv}/bin/python $out/bin/trimage \
-          --add-flags "$out/trimage/trimage.py" \
-          --prefix PATH : ${binPath} \
-          "''${qtWrapperArgs[@]}"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Cross-platform tool for optimizing PNG and JPG files";
-    homepage = "https://github.com/Kilian/Trimage";
-    license = lib.licenses.mit;
-    mainProgram = "trimage";
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-}
diff --git a/pkgs/by-name/tr/trimage/package.nix b/pkgs/by-name/tr/trimage/package.nix
new file mode 100644
index 000000000000..594930775a1c
--- /dev/null
+++ b/pkgs/by-name/tr/trimage/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  python3,
+  installShellFiles,
+  makeWrapper,
+  qt5,
+
+  advancecomp,
+  jpegoptim,
+  optipng,
+  pngcrush,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: with ps; [ pyqt5 ]);
+
+  binPath = lib.makeBinPath [
+    advancecomp
+    jpegoptim
+    optipng
+    pngcrush
+  ];
+in
+stdenv.mkDerivation {
+  pname = "trimage";
+  version = "1.0.7-dev";
+
+  src = fetchFromGitHub {
+    owner = "Kilian";
+    repo = "Trimage";
+    rev = "ad74684272a31eee6af289cc59fd90fd962d2806";
+    hash = "sha256-jdcGGTqr3f3Xnp6thYmASQYiZh9nagLUTmlFnJ5Hqmc=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    qt5.wrapQtAppsHook
+  ];
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R trimage $out
+
+    installManPage doc/trimage.1
+    install -Dm444 desktop/trimage.desktop -t $out/share/applications
+    install -Dm444 desktop/trimage.svg -t $out/share/icons/hicolor/scalable/apps
+
+    makeWrapper ${pythonEnv}/bin/python $out/bin/trimage \
+          --add-flags "$out/trimage/trimage.py" \
+          --prefix PATH : ${binPath} \
+          "''${qtWrapperArgs[@]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform tool for optimizing PNG and JPG files";
+    homepage = "https://github.com/Kilian/Trimage";
+    license = lib.licenses.mit;
+    mainProgram = "trimage";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3226511390c..0d0f20c92215 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1143,8 +1143,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudio CoreGraphics Foundation IOKit MediaPlayer Security;
   };
 
-  trimage = callPackage ../applications/graphics/trimage { inherit (qt5) wrapQtAppsHook; };
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   valeronoi = qt6Packages.callPackage ../tools/misc/valeronoi { };
