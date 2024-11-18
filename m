From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onthespot: 0.5 -> 1.0.4
Date: Mon, 18 Nov 2024 06:04:32 +0000
Message-ID: <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
In-Reply-To: <356878@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878/commits/88a215d87c65c54a629680b8909e629ad97e449f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onthespot/package.nix | 37 +++++++++++++++------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
index 4ab6d14f59c0..308f6ee7b65f 100644
--- a/pkgs/by-name/on/onthespot/package.nix
+++ b/pkgs/by-name/on/onthespot/package.nix
@@ -4,22 +4,26 @@
   fetchFromGitHub,
   makeDesktopItem,
   python3,
-  libsForQt5,
+  kdePackages,
   ffmpeg,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "onthespot";
-  version = "0.5";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "casualsnek";
+    owner = "justin025";
     repo = "onthespot";
     tag = "v${version}";
-    hash = "sha256-VaJBNsT7uNOGY43GnzhUqDQNiPoFZcc2UaIfOKgkufg=";
+    hash = "sha256-W/7xfdSCrKrvG5M5IMPQyifjgE4H7t98YS4230HQd9c=";
   };
 
+  build-system = [ python3.pkgs.setuptools ];
+
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   pythonRemoveDeps = [
     "PyQt5-Qt5"
     "PyQt5-stubs"
@@ -30,9 +34,9 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
-  nativeBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = [
     copyDesktopItems
-    libsForQt5.wrapQtAppsHook
+    kdePackages.wrapQtAppsHook
   ];
 
   dependencies = with python3.pkgs; [
@@ -40,27 +44,26 @@ python3.pkgs.buildPythonApplication rec {
     charset-normalizer
     defusedxml
     ffmpeg
+    flask
     librespot
     music-tag
     packaging
     pillow
     protobuf
-    pyqt5
-    pyqt5-sip
+    pyperclip
+    pyqt6
+    pyqt6-sip
     pyxdg
+    qt6.qtbase
     requests
-    setuptools
     show-in-file-manager
     urllib3
+    yt-dlp
     zeroconf
   ];
 
   postInstall = ''
-    install -Dm444 $src/src/onthespot/resources/icon.png $out/share/icons/hicolor/256x256/apps/onthespot.png
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    install -Dm444 $src/src/onthespot/resources/icons/onthespot.png $out/share/icons/hicolor/256x256/apps/onthespot.png
   '';
 
   desktopItems = [
@@ -70,14 +73,14 @@ python3.pkgs.buildPythonApplication rec {
       icon = "onthespot";
       desktopName = "Onthespot";
       comment = meta.description;
-      categories = [ "Audio" ];
+      categories = [ "AudioVideo" ];
     })
   ];
 
   meta = {
     description = "QT based Spotify music downloader written in Python";
-    homepage = "https://github.com/casualsnek/onthespot";
-    changelog = "https://github.com/casualsnek/onthespot/releases/tag/v${version}";
+    homepage = "https://github.com/justin025/onthespot";
+    changelog = "https://github.com/justin025/onthespot/releases/tag/v${version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       onny
