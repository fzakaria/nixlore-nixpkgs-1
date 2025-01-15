From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] dm-media-converter: init at 2.5.5
Date: Wed, 15 Jan 2025 03:03:00 +0000
Message-ID: <373921.patch.1319361b35ce@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/1319361b35ce121cf74df9a741fb655aa6ca8d12
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/dm-media-converter/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/video/dm-media-converter/default.nix

diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
new file mode 100644
index 000000000000..f750bbde5b86
--- /dev/null
+++ b/pkgs/applications/video/dm-media-converter/default.nix
@@ -0,0 +1,59 @@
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
+
+
+  meta = with lib; {
+    description = "Cross-platform FFmpeg frontend (GUI) exposing some of its features.";
+    homepage = "https://sites.google.com/site/dmsimpleapps";
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [
+      kilgarragh
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ce1e3fcdf7b..c70b1b0a66b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3054,6 +3054,8 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
+  dm-media-converter = libsForQt5.callPackage ../applications/video/dm-media-converter { };
+
   dmd = callPackage ../by-name/dm/dmd/package.nix ({
     inherit (darwin.apple_sdk.frameworks) Foundation;
   } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
