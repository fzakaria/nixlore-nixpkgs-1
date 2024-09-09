From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] {xine-lib,xine-ui}: migrate to by-name
Date: Mon, 09 Sep 2024 16:37:18 +0000
Message-ID: <340813.patch.af2f74585f9f@nixpkgs.nixlore.dev>
In-Reply-To: <340813@nixpkgs.nixlore.dev>
References: <340813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340813/commits/af2f74585f9fb5b517aea0592491809b1cb36a01
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/xine/lib.nix | 92 ----------------------------
 pkgs/applications/video/xine/ui.nix  | 78 -----------------------
 pkgs/by-name/xi/xine-lib/package.nix | 92 ++++++++++++++++++++++++++++
 pkgs/by-name/xi/xine-ui/package.nix  | 78 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  3 -
 5 files changed, 170 insertions(+), 173 deletions(-)
 delete mode 100644 pkgs/applications/video/xine/lib.nix
 delete mode 100644 pkgs/applications/video/xine/ui.nix
 create mode 100644 pkgs/by-name/xi/xine-lib/package.nix
 create mode 100644 pkgs/by-name/xi/xine-ui/package.nix

diff --git a/pkgs/applications/video/xine/lib.nix b/pkgs/applications/video/xine/lib.nix
deleted file mode 100644
index 641243ee77c6..000000000000
--- a/pkgs/applications/video/xine/lib.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, aalib
-, alsa-lib
-, autoreconfHook
-, ffmpeg
-, flac
-, libGL
-, libGLU
-, libX11
-, libXext
-, libXinerama
-, libXv
-, libcaca
-, libcdio
-, libmng
-, libmpcdec
-, libpulseaudio
-, libtheora
-, libv4l
-, libvorbis
-, libxcb
-, ncurses
-, perl
-, pkg-config
-, speex
-, vcdimager
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xine-lib";
-  version = "1.2.13";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xine/xine-lib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XxDW1xikpRwX7RsysDHU+bgLBh6CdlNbK+MeWsS3Xm8=";
-  };
-
-  outputs = [ "out" "dev" "man" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    aalib
-    alsa-lib
-    ffmpeg
-    flac
-    libGL
-    libGLU
-    libX11
-    libXext
-    libXinerama
-    libXv
-    libcaca
-    libcdio
-    libmng
-    libmpcdec
-    libpulseaudio
-    libtheora
-    libv4l
-    libvorbis
-    libxcb
-    ncurses
-    perl
-    speex
-    vcdimager
-    zlib
-    libX11
-    libXext
-    libXinerama
-    libXv
-    libxcb
-  ];
-
-  enableParallelBuilding = true;
-
-  env.NIX_LDFLAGS = "-lxcb-shm";
-
-  meta = {
-    homepage = "https://xine.sourceforge.net/";
-    description = "High-performance, portable and reusable multimedia playback engine";
-    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/xine/ui.nix b/pkgs/applications/video/xine/ui.nix
deleted file mode 100644
index 84631a8c4579..000000000000
--- a/pkgs/applications/video/xine/ui.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, autoreconfHook
-, curl
-, libXext
-, libXft
-, libXi
-, libXinerama
-, libXtst
-, libXv
-, libXxf86vm
-, libjpeg
-, libpng
-, lirc
-, ncurses
-, pkg-config
-, readline
-, shared-mime-info
-, xine-lib
-, xorgproto
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xine-ui";
-  version = "0.99.14";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xine/xine-ui-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1NSQ1c7OcOK7mEnJ5ILyz4evAwLUUbYUR2/cw2Qs2cM=";
-  };
-
-  outputs = [ "out" "dev" "lib" "man" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    shared-mime-info
-  ];
-
-  buildInputs = [
-    curl
-    libXext
-    libXft
-    libXi
-    libXinerama
-    libXtst
-    libXv
-    libXxf86vm
-    libjpeg
-    libpng
-    lirc
-    ncurses
-    readline
-    xine-lib
-    xorgproto
-  ];
-
-  configureFlags = [ "--with-readline=${readline.dev}" ];
-
-  env = {
-    LIRC_CFLAGS="-I${lirc}/include";
-    LIRC_LIBS="-L ${lirc}/lib -llirc_client";
-  };
-
-  postInstall = ''
-    substituteInPlace $out/share/applications/xine.desktop \
-      --replace "MimeType=;" "MimeType="
-  '';
-
-  meta = {
-    homepage = "https://xine.sourceforge.net/";
-    description = "Xlib-based frontend for Xine video player";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
new file mode 100644
index 000000000000..641243ee77c6
--- /dev/null
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -0,0 +1,92 @@
+{ lib
+, stdenv
+, fetchurl
+, aalib
+, alsa-lib
+, autoreconfHook
+, ffmpeg
+, flac
+, libGL
+, libGLU
+, libX11
+, libXext
+, libXinerama
+, libXv
+, libcaca
+, libcdio
+, libmng
+, libmpcdec
+, libpulseaudio
+, libtheora
+, libv4l
+, libvorbis
+, libxcb
+, ncurses
+, perl
+, pkg-config
+, speex
+, vcdimager
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xine-lib";
+  version = "1.2.13";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xine/xine-lib-${finalAttrs.version}.tar.xz";
+    hash = "sha256-XxDW1xikpRwX7RsysDHU+bgLBh6CdlNbK+MeWsS3Xm8=";
+  };
+
+  outputs = [ "out" "dev" "man" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    aalib
+    alsa-lib
+    ffmpeg
+    flac
+    libGL
+    libGLU
+    libX11
+    libXext
+    libXinerama
+    libXv
+    libcaca
+    libcdio
+    libmng
+    libmpcdec
+    libpulseaudio
+    libtheora
+    libv4l
+    libvorbis
+    libxcb
+    ncurses
+    perl
+    speex
+    vcdimager
+    zlib
+    libX11
+    libXext
+    libXinerama
+    libXv
+    libxcb
+  ];
+
+  enableParallelBuilding = true;
+
+  env.NIX_LDFLAGS = "-lxcb-shm";
+
+  meta = {
+    homepage = "https://xine.sourceforge.net/";
+    description = "High-performance, portable and reusable multimedia playback engine";
+    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
new file mode 100644
index 000000000000..84631a8c4579
--- /dev/null
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchurl
+, autoreconfHook
+, curl
+, libXext
+, libXft
+, libXi
+, libXinerama
+, libXtst
+, libXv
+, libXxf86vm
+, libjpeg
+, libpng
+, lirc
+, ncurses
+, pkg-config
+, readline
+, shared-mime-info
+, xine-lib
+, xorgproto
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xine-ui";
+  version = "0.99.14";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xine/xine-ui-${finalAttrs.version}.tar.xz";
+    hash = "sha256-1NSQ1c7OcOK7mEnJ5ILyz4evAwLUUbYUR2/cw2Qs2cM=";
+  };
+
+  outputs = [ "out" "dev" "lib" "man" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    curl
+    libXext
+    libXft
+    libXi
+    libXinerama
+    libXtst
+    libXv
+    libXxf86vm
+    libjpeg
+    libpng
+    lirc
+    ncurses
+    readline
+    xine-lib
+    xorgproto
+  ];
+
+  configureFlags = [ "--with-readline=${readline.dev}" ];
+
+  env = {
+    LIRC_CFLAGS="-I${lirc}/include";
+    LIRC_LIBS="-L ${lirc}/lib -llirc_client";
+  };
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/xine.desktop \
+      --replace "MimeType=;" "MimeType="
+  '';
+
+  meta = {
+    homepage = "https://xine.sourceforge.net/";
+    description = "Xlib-based frontend for Xine video player";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdc85bebc9df..d7609bba15c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34513,9 +34513,6 @@ with pkgs;
 
   xfractint = callPackage ../applications/graphics/xfractint { };
 
-  xine-ui = callPackage ../applications/video/xine/ui.nix { };
-  xine-lib = callPackage ../applications/video/xine/lib.nix { };
-
   xlsxgrep = callPackage ../applications/search/xlsxgrep { };
 
   xmind = callPackage ../applications/misc/xmind { };
