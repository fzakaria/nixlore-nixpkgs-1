From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt5.qtwebengine: fix plugin load path in propagated ALSA
Date: Fri, 26 Jan 2024 20:05:58 +0000
Message-ID: <284089.patch.c4d1e2ffb2e2@nixpkgs.nixlore.dev>
In-Reply-To: <284089@nixpkgs.nixlore.dev>
References: <284089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284089/commits/c4d1e2ffb2e22114c7964c0f0a21d913400becea
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 3503067aca75..a6693cb209fe 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -11,7 +11,7 @@
 , fontconfig, freetype, harfbuzz, icu, dbus, libdrm
 , zlib, minizip, libjpeg, libpng, libtiff, libwebp, libopus
 , jsoncpp, protobuf, libvpx, srtp, snappy, nss, libevent
-, alsa-lib
+, alsa-lib-with-plugins
 , pulseaudio
 , libcap
 , pciutils
@@ -202,7 +202,7 @@ qtModule ({
     dbus zlib minizip snappy nss protobuf jsoncpp
 
     # Audio formats
-    alsa-lib
+    alsa-lib-with-plugins
     pulseaudio
 
     # Text rendering
