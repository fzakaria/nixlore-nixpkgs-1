From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] dm-media-converter: renamed and moved package.nix correctly
Date: Wed, 15 Jan 2025 03:03:07 +0000
Message-ID: <373921.patch.b3a57f2e08c5@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/b3a57f2e08c5eab5c49285c7a8515ea4af23b7b2
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-media-converter            | 57 -------------------
 .../by-name/dm/dm-media-converter/package.nix | 57 +++++++++++++++++++
 2 files changed, 57 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/dm/dm-media-converter
 create mode 100644 pkgs/by-name/dm/dm-media-converter/package.nix

diff --git a/pkgs/by-name/dm/dm-media-converter b/pkgs/by-name/dm/dm-media-converter
deleted file mode 100644
index fe9710cc1624..000000000000
--- a/pkgs/by-name/dm/dm-media-converter
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  autoPatchelfHook,
-  fetchurl,
-  ffmpeg,
-  lib,
-  libqt5pas,
-  libX11,
-  numactl,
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
diff --git a/pkgs/by-name/dm/dm-media-converter/package.nix b/pkgs/by-name/dm/dm-media-converter/package.nix
new file mode 100644
index 000000000000..fe9710cc1624
--- /dev/null
+++ b/pkgs/by-name/dm/dm-media-converter/package.nix
@@ -0,0 +1,57 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  ffmpeg,
+  lib,
+  libqt5pas,
+  libX11,
+  numactl,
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
