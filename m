From: "Kevin Puetz" <puetzk@puetzk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt6.qtmultimedia: Compile hardware-accelerated VAAPI
Date: Sun, 03 Dec 2023 19:57:05 +0000
Message-ID: <271922.patch.d3de574b8ccc@nixpkgs.nixlore.dev>
In-Reply-To: <271922@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922/commits/d3de574b8ccc0e98b4490197265f60b03b36c0e9
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtmultimedia.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index 20c7f8fcf195..2545ee1a740c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -14,6 +14,7 @@
 , gst-libav
 , gst-vaapi
 , ffmpeg_6
+, libva
 , libpulseaudio
 , wayland
 , libXrandr
@@ -27,7 +28,7 @@ qtModule {
   pname = "qtmultimedia";
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libunwind orc ffmpeg_6 ]
-    ++ lib.optionals stdenv.isLinux [ libpulseaudio elfutils alsa-lib wayland libXrandr ];
+    ++ lib.optionals stdenv.isLinux [ libpulseaudio elfutils alsa-lib wayland libXrandr libva ];
   propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools qtquick3d ]
     ++ lib.optionals stdenv.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ]
     ++ lib.optionals stdenv.isDarwin [ VideoToolbox ];
