From: "Kilgarragh" <126100118+Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Move pkgs/applications/video/dm-media-converter/default.nix to pkgs/by-name/dm/dm-media-converter
Date: Wed, 15 Jan 2025 03:03:04 +0000
Message-ID: <373921.patch.2a1761b2c336@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/2a1761b2c3362009136a9368652037bf1d7ec9c4
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/dm-media-converter/default.nix      | 56 -------------------
 pkgs/by-name/dm/dm-media-converter            | 56 +++++++++++++++++++
 2 files changed, 56 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/video/dm-media-converter/default.nix
 create mode 100644 pkgs/by-name/dm/dm-media-converter

diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
deleted file mode 100644
index b85f7ca93d43..000000000000
--- a/pkgs/applications/video/dm-media-converter/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  autoPatchelfHook,
-  fetchurl,
-  ffmpeg,
-  lib,
-  libqt5pas,
-  libX11,
-  qtbase,
-  stdenv,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dm-media-converter";
-  version = "2.5.5";
-
-  src = fetchurl {
-    url = "https://drive.usercontent.google.com/download?id=1xBg3mCfvl8TlB4CyacD8YQN0CvHcdn7I&export=download&confirm=t";
-    sha256 = "sha256-Jn/Zf5fKIzKjP7GoMuOFq4QlG29azcoEAT/qySAofLA=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libqt5pas
-    libX11
-    ffmpeg
-    qtbase
-    numactl
-  ];
-
-  sourceRoot = ".";
-
-  unpackCmd = "tar -xzf $src --strip-components=1";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-
-    mv dmMediaConverter bin --target-directory $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform FFmpeg GUI supporting many common encoding options";
-    homepage = "https://sites.google.com/site/dmsimpleapps";
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ kilgarragh ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/dm/dm-media-converter b/pkgs/by-name/dm/dm-media-converter
new file mode 100644
index 000000000000..b85f7ca93d43
--- /dev/null
+++ b/pkgs/by-name/dm/dm-media-converter
@@ -0,0 +1,56 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  ffmpeg,
+  lib,
+  libqt5pas,
+  libX11,
+  qtbase,
+  stdenv,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dm-media-converter";
+  version = "2.5.5";
+
+  src = fetchurl {
+    url = "https://drive.usercontent.google.com/download?id=1xBg3mCfvl8TlB4CyacD8YQN0CvHcdn7I&export=download&confirm=t";
+    sha256 = "sha256-Jn/Zf5fKIzKjP7GoMuOFq4QlG29azcoEAT/qySAofLA=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libqt5pas
+    libX11
+    ffmpeg
+    qtbase
+    numactl
+  ];
+
+  sourceRoot = ".";
+
+  unpackCmd = "tar -xzf $src --strip-components=1";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    mv dmMediaConverter bin --target-directory $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform FFmpeg GUI supporting many common encoding options";
+    homepage = "https://sites.google.com/site/dmsimpleapps";
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ kilgarragh ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
