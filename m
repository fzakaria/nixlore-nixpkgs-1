From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] qt-6: respect pulseaudioSupport
Date: Sat, 04 Nov 2023 21:36:07 +0000
Message-ID: <265528.patch.11b825ec3da4@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/11b825ec3da4602a97e86c32322c86858b38177b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtmultimedia.nix | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix  | 6 +++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index 538687dce58a..9fcbc9d559a3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -12,7 +12,7 @@
 , gst-plugins-good
 , gst-libav
 , gst-vaapi
-, libpulseaudio
+, pulseaudioSupport ? stdenv.hostPlatform.isLinux, libpulseaudio
 , wayland
 , elfutils
 , libunwind
@@ -24,7 +24,7 @@ qtModule {
   pname = "qtmultimedia";
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libunwind orc ]
-    ++ lib.optionals stdenv.isLinux [ libpulseaudio elfutils alsa-lib wayland ];
+    ++ lib.optionals pulseaudioSupport [ libpulseaudio ] ++ lib.optionals stdenv.isLinux [ elfutils alsa-lib wayland ];
   propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools ]
     ++ lib.optionals stdenv.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ]
     ++ lib.optionals stdenv.isDarwin [ VideoToolbox ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 3fdae371ed03..fcf73cc68d59 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -43,7 +43,7 @@
 , libevent
 , openssl
 , alsa-lib
-, pulseaudio
+, pulseaudioSupport ? stdenv.hostPlatform.isLinux, pulseaudio
 , libcap
 , pciutils
 , systemd
@@ -129,7 +129,9 @@ qtModule {
     # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
     ../patches/qtwebengine-xkb-includes.patch
 
+  ] ++ lib.optionals pulseaudioSupport [
     ../patches/qtwebengine-link-pulseaudio.patch
+  ] ++ [
 
     # Override locales install path so they go to QtWebEngine's $out
     ../patches/qtwebengine-locales-path.patch
@@ -241,7 +243,9 @@ qtModule {
 
     # Audio formats
     alsa-lib
+  ] ++ lib.optionals pulseaudioSupport [
     pulseaudio
+  ] ++ [
 
     # Text rendering
     fontconfig
