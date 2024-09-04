From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weston: 13.0.3 -> 14.0.0
Date: Wed, 04 Sep 2024 13:01:53 +0000
Message-ID: <339537.patch.57808a38ec26@nixpkgs.nixlore.dev>
In-Reply-To: <339537@nixpkgs.nixlore.dev>
References: <339537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339537/commits/57808a38ec26c734a62b81a1066b6891d62219a9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/weston/default.nix        | 23 ++++++-------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index e9f8f245dfa7..e0a76e219535 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -1,10 +1,9 @@
 { lib, stdenv, fetchurl
 , meson, ninja, pkg-config, python3, wayland-scanner
-, cairo, libGL, libdrm, libevdev, libinput, libxkbcommon, mesa, seatd, wayland
-, wayland-protocols, xcbutilcursor
+, cairo, libGL, libdisplay-info, libdrm, libevdev, libinput, libxkbcommon, mesa
+, seatd, wayland, wayland-protocols, xcbutilcursor
 
 , demoSupport ? true
-, hdrSupport ? true, libdisplay-info
 , jpegSupport ? true, libjpeg
 , lcmsSupport ? true, lcms2
 , pangoSupport ? true, pango
@@ -19,27 +18,19 @@
 
 stdenv.mkDerivation rec {
   pname = "weston";
-  version = "13.0.3";
+  version = "14.0.0";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/wayland/weston/-/releases/${version}/downloads/weston-${version}.tar.xz";
-    hash = "sha256-J/aNluO5fZjare8TogI1ZSSST6OBQY+mcWuRNu8JkJM=";
+    hash = "sha256-R/0DJbC5SOmwA6OP306zqFgfP9x0C4kys1roeTv05KU=";
   };
 
-  postPatch = ''
-    # raise neatvnc version bound to < 0.9.0
-    # https://gitlab.freedesktop.org/wayland/weston/-/issues/890
-    substituteInPlace libweston/backend-vnc/meson.build \
-      --replace-fail "'neatvnc', version: ['>= 0.7.0', '< 0.8.0']" "'neatvnc', version: ['>= 0.7.0', '< 0.9.0']"
-  '';
-
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [ meson ninja pkg-config python3 wayland-scanner ];
   buildInputs = [
-    cairo libGL libdrm libevdev libinput libxkbcommon mesa seatd wayland
-    wayland-protocols
-  ] ++ lib.optional hdrSupport libdisplay-info
-    ++ lib.optional jpegSupport libjpeg
+    cairo libGL libdisplay-info libdrm libevdev libinput libxkbcommon mesa seatd
+    wayland wayland-protocols
+  ] ++ lib.optional jpegSupport libjpeg
     ++ lib.optional lcmsSupport lcms2
     ++ lib.optional pangoSupport pango
     ++ lib.optional pipewireSupport pipewire
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d1116db509..b0fce52ae7b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34530,7 +34530,6 @@ with pkgs;
 
   westonLite = weston.override {
     demoSupport = false;
-    hdrSupport = false;
     jpegSupport = false;
     lcmsSupport = false;
     pangoSupport = false;
