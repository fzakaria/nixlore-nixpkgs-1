From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update mpv propagatedBuildInputs
Date: Mon, 13 May 2024 05:24:03 +0000
Message-ID: <311268.patch.57a4dd921b30@nixpkgs.nixlore.dev>
In-Reply-To: <311268@nixpkgs.nixlore.dev>
References: <311268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311268/commits/57a4dd921b304688ad7d94a83d54ca6276115a92
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move libass `libarchive`, `libdvdnav`, `mujs`, and `lcms2` to `propagatedBuildInputs`
---
 pkgs/applications/video/mpv/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 163729d879b9..7928713841c6 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -167,27 +167,30 @@ in stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optionals swiftSupport [ swift ]
   ++ lib.optionals waylandSupport [ wayland-scanner ];
 
+  propagatedBuildInputs = [
+    libass
+  ]
+  ++ lib.optionals archiveSupport     [ libarchive ]
+  ++ lib.optionals cmsSupport         [ lcms2 ]
+  ++ lib.optionals dvdnavSupport      [ libdvdnav libdvdnav.libdvdread ]
+  ++ lib.optionals javascriptSupport  [ mujs ];
+
   buildInputs = [
     bash
     ffmpeg
     freetype
-    libass
     libplacebo
     libpthreadstubs
     libuchardet
     luaEnv
     python3
   ] ++ lib.optionals alsaSupport        [ alsa-lib ]
-    ++ lib.optionals archiveSupport     [ libarchive ]
     ++ lib.optionals bluraySupport      [ libbluray ]
     ++ lib.optionals bs2bSupport        [ libbs2b ]
     ++ lib.optionals cacaSupport        [ libcaca ]
     ++ lib.optionals cddaSupport        [ libcdio libcdio-paranoia ]
-    ++ lib.optionals cmsSupport         [ lcms2 ]
     ++ lib.optionals drmSupport         [ libdrm mesa ]
-    ++ lib.optionals dvdnavSupport      [ libdvdnav libdvdnav.libdvdread ]
     ++ lib.optionals jackaudioSupport   [ libjack2 ]
-    ++ lib.optionals javascriptSupport  [ mujs ]
     ++ lib.optionals libpngSupport      [ libpng ]
     ++ lib.optionals openalSupport      [ openalSoft ]
     ++ lib.optionals pipewireSupport    [ pipewire ]
