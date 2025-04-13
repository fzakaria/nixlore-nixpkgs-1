From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tageditor: migrate to by-name
Date: Sun, 13 Apr 2025 18:39:21 +0000
Message-ID: <398418.patch.3a524b8e0ecf@nixpkgs.nixlore.dev>
In-Reply-To: <398418@nixpkgs.nixlore.dev>
References: <398418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398418/commits/3a524b8e0ecf2d3100f065b9d424998cc8ab4f47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tageditor/default.nix | 62 -------------------
 pkgs/by-name/ta/tageditor/package.nix         | 58 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/audio/tageditor/default.nix
 create mode 100644 pkgs/by-name/ta/tageditor/package.nix

diff --git a/pkgs/applications/audio/tageditor/default.nix b/pkgs/applications/audio/tageditor/default.nix
deleted file mode 100644
index 7ac0a227d261..000000000000
--- a/pkgs/applications/audio/tageditor/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  cpp-utilities,
-  qtutilities,
-  mp4v2,
-  libid3tag,
-  qtbase,
-  qttools,
-  qtwebengine,
-  qtx11extras,
-  tagparser,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tageditor";
-  version = "3.9.5";
-
-  src = fetchFromGitHub {
-    owner = "martchus";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Sia6Y/V81WQj4oWjZAAR4o3TngfWq7sWxxiKEuFjQ2M=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    mp4v2
-    libid3tag
-    qtbase
-    qttools
-    qtx11extras
-    qtwebengine
-    cpp-utilities
-    qtutilities
-    tagparser
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/*.app $out/Applications
-    ln -s $out/Applications/tageditor.app/Contents/MacOS/tageditor $out/bin/tageditor
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Martchus/tageditor";
-    description = "Tag editor with Qt GUI and command-line interface supporting MP4/M4A/AAC (iTunes), ID3, Vorbis, Opus, FLAC and Matroska";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.matthiasbeyer ];
-    platforms = platforms.unix;
-    mainProgram = "tageditor";
-  };
-}
diff --git a/pkgs/by-name/ta/tageditor/package.nix b/pkgs/by-name/ta/tageditor/package.nix
new file mode 100644
index 000000000000..f0babd818ed2
--- /dev/null
+++ b/pkgs/by-name/ta/tageditor/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  cpp-utilities,
+  mp4v2,
+  libid3tag,
+  libsForQt5,
+  qt5,
+  tagparser,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tageditor";
+  version = "3.9.5";
+
+  src = fetchFromGitHub {
+    owner = "martchus";
+    repo = "tageditor";
+    tag = "v${version}";
+    hash = "sha256-Sia6Y/V81WQj4oWjZAAR4o3TngfWq7sWxxiKEuFjQ2M=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    mp4v2
+    libid3tag
+    qt5.qtbase
+    qt5.qttools
+    qt5.qtx11extras
+    qt5.qtwebengine
+    cpp-utilities
+    libsForQt5.qtutilities
+    tagparser
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/*.app $out/Applications
+    ln -s $out/Applications/tageditor.app/Contents/MacOS/tageditor $out/bin/tageditor
+  '';
+
+  meta = {
+    homepage = "https://github.com/Martchus/tageditor";
+    description = "Tag editor with Qt GUI and command-line interface supporting MP4/M4A/AAC (iTunes), ID3, Vorbis, Opus, FLAC and Matroska";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+    platforms = lib.platforms.unix;
+    mainProgram = "tageditor";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4d7c6373129..f34e4e5937d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11351,8 +11351,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
-  tageditor = libsForQt5.callPackage ../applications/audio/tageditor { };
-
   tclap = tclap_1_2;
 
   tclap_1_2 = callPackage ../development/libraries/tclap/1.2.nix { };
