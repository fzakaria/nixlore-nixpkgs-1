From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] teamspeak_client: remove unnecessary dependencies
Date: Thu, 07 Nov 2024 07:24:04 +0000
Message-ID: <354161.patch.49a5c6431cb9@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/49a5c6431cb9fca75f7291492ff0cb82d1a93c6e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know what these are here for but they're not in any of the
binaries' NEEDED sections, so let's yeet them.

autoPatchelfHook ensures we have all required libraries.
---
 .../instant-messengers/teamspeak/client.nix   | 53 +++++--------------
 1 file changed, 13 insertions(+), 40 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 52c46461a59c..154d00bf0e71 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -5,20 +5,10 @@
   fetchzip,
   makeWrapper,
   makeDesktopItem,
-  zlib,
   glib,
-  libpng,
-  freetype,
-  openssl,
-  xorg,
-  fontconfig,
   qt5,
   libsForQt5,
   xkeyboard_config,
-  alsa-lib,
-  libpulseaudio ? null,
-  libredirect,
-  which,
   perl,
   libcxx,
   autoPatchelfHook,
@@ -57,41 +47,24 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
-    which
     perl # Installer script needs `shasum`
     qt5.wrapQtAppsHook
     autoPatchelfHook
   ];
 
-  buildInputs = [
-    zlib
-    glib
-    libpng
-    freetype
-    xorg.libSM
-    xorg.libICE
-    xorg.libXrender
-    openssl
-    xorg.libXrandr
-    xorg.libXfixes
-    xorg.libXcursor
-    xorg.libXinerama
-    xorg.libxcb
-    fontconfig
-    xorg.libXext
-    xorg.libX11
-    alsa-lib
-    libpulseaudio
-    libsForQt5.quazip
-    libcxx
-    libredirect
-  ] ++ (with qt5; [
-    qtbase
-    qtwebengine
-    qtwebchannel
-    qtsvg
-    qtwebsockets
-  ]);
+  buildInputs =
+    [
+      libsForQt5.quazip
+      glib
+      libcxx
+    ]
+    ++ (with qt5; [
+      qtbase
+      qtwebengine
+      qtwebchannel
+      qtwebsockets
+      qtsvg
+    ]);
 
   # This just runs the installer script. If it gets stuck at something like
   # ++ exec
