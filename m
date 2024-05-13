From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smplayer: migrate to by-name
Date: Mon, 13 May 2024 20:53:35 +0000
Message-ID: <311466.patch.cb7760c205ee@nixpkgs.nixlore.dev>
In-Reply-To: <311466@nixpkgs.nixlore.dev>
References: <311466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311466/commits/cb7760c205ee701eb8e8a0e5d6dcd01c9a50cea0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/smplayer/default.nix | 62 ------------------
 pkgs/by-name/sm/smplayer/package.nix         | 66 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 66 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/video/smplayer/default.nix
 create mode 100644 pkgs/by-name/sm/smplayer/package.nix

diff --git a/pkgs/applications/video/smplayer/default.nix b/pkgs/applications/video/smplayer/default.nix
deleted file mode 100644
index 513468cb16cf..000000000000
--- a/pkgs/applications/video/smplayer/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, qmake
-, qtscript
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "smplayer";
-  version = "23.12.0";
-
-  src = fetchFromGitHub {
-    owner = "smplayer-dev";
-    repo = "smplayer";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ip4y9GF2u1yl1Ts8T9XcFg9wdXVTYXfDrrPuHLz6oSs=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtscript
-  ];
-
-  dontUseQmakeConfigure = true;
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  meta = {
-    homepage = "https://www.smplayer.info";
-    description = "A complete front-end for MPlayer";
-    longDescription = ''
-      SMPlayer is a free media player for Windows and Linux with built-in codecs
-      that can play virtually all video and audio formats. It doesn't need any
-      external codecs. Just install SMPlayer and you'll be able to play all
-      formats without the hassle to find and install codec packs.
-
-      One of the most interesting features of SMPlayer: it remembers the
-      settings of all files you play. So you start to watch a movie but you have
-      to leave... don't worry, when you open that movie again it will be resumed
-      at the same point you left it, and with the same settings: audio track,
-      subtitles, volume...
-
-      SMPlayer is a graphical user interface (GUI) for the award-winning
-      MPlayer, which is capable of playing almost all known video and audio
-      formats. But apart from providing access for the most common and useful
-      options of MPlayer, SMPlayer adds other interesting features like the
-      possibility to play Youtube videos or download subtitles.
-    '';
-    changelog = "https://github.com/smplayer-dev/smplayer/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
-# TODO [ AndersonTorres ]: create a wrapper including mplayer/mpv
diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
new file mode 100644
index 000000000000..67ec92ddaef5
--- /dev/null
+++ b/pkgs/by-name/sm/smplayer/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qt5
+}:
+
+let
+  inherit (qt5)
+    qmake
+    qtscript
+    wrapQtAppsHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smplayer";
+  version = "23.12.0";
+
+  src = fetchFromGitHub {
+    owner = "smplayer-dev";
+    repo = "smplayer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ip4y9GF2u1yl1Ts8T9XcFg9wdXVTYXfDrrPuHLz6oSs=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtscript
+  ];
+
+  dontUseQmakeConfigure = true;
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    homepage = "https://www.smplayer.info";
+    description = "A complete front-end for MPlayer";
+    longDescription = ''
+      SMPlayer is a free media player for Windows and Linux with built-in codecs
+      that can play virtually all video and audio formats. It doesn't need any
+      external codecs. Just install SMPlayer and you'll be able to play all
+      formats without the hassle to find and install codec packs.
+
+      One of the most interesting features of SMPlayer: it remembers the
+      settings of all files you play. So you start to watch a movie but you have
+      to leave... don't worry, when you open that movie again it will be resumed
+      at the same point you left it, and with the same settings: audio track,
+      subtitles, volume...
+
+      SMPlayer is a graphical user interface (GUI) for the award-winning
+      MPlayer, which is capable of playing almost all known video and audio
+      formats. But apart from providing access for the most common and useful
+      options of MPlayer, SMPlayer adds other interesting features like the
+      possibility to play Youtube videos or download subtitles.
+    '';
+    changelog = "https://github.com/smplayer-dev/smplayer/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
+# TODO [ AndersonTorres ]: create a wrapper including mplayer/mpv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee2907d324cc..75d4e2a0e7d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33280,8 +33280,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  smplayer = libsForQt5.callPackage ../applications/video/smplayer { };
-
   smtube = libsForQt5.callPackage ../applications/video/smtube { };
 
   softmaker-office = callPackage ../applications/office/softmaker/softmaker_office.nix { };
