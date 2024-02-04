From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fastfetch: add waylandSupport option
Date: Sun, 04 Feb 2024 18:54:50 +0000
Message-ID: <286341.patch.69206539d4c9@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341/commits/69206539d4c9c613855063b0e56ff521fa73a91b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix    | 2 +-
 pkgs/tools/misc/fastfetch/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index ede41747317e..f03c055a6e1d 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -30,7 +30,7 @@ with lib;
       beam = super.beam_nox;
       cairo = super.cairo.override { x11Support = false; };
       dbus = super.dbus.override { x11Support = false; };
-      fastfetch = super.fastfetch.override { x11Support = false; };
+      fastfetch = super.fastfetch.override { waylandSupport = false; x11Support = false; };
       ffmpeg_4 = super.ffmpeg_4.override { ffmpegVariant = "headless"; };
       ffmpeg_5 = super.ffmpeg_5.override { ffmpegVariant = "headless"; };
       # dep of graphviz, libXpm is optional for Xpm support
diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
index a2ebc67e4191..bcbdecd6d000 100644
--- a/pkgs/tools/misc/fastfetch/default.nix
+++ b/pkgs/tools/misc/fastfetch/default.nix
@@ -28,6 +28,7 @@
 , xfce
 , yyjson
 , zlib
+, waylandSupport ? true
 , x11Support ? true
 }:
 
@@ -66,8 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     pciutils
     rpm
     vulkan-loader
-    wayland
     zlib
+  ] ++ lib.optionals waylandSupport [
+    wayland
   ] ++ lib.optionals x11Support [
     libXrandr
     libglvnd
@@ -93,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
     (lib.cmakeBool "ENABLE_SYSTEM_YYJSON" true)
     (lib.cmakeBool "ENABLE_GLX" x11Support)
+    (lib.cmakeBool "ENABLE_WAYLAND" waylandSupport)
     (lib.cmakeBool "ENABLE_X11" x11Support)
     (lib.cmakeBool "ENABLE_XCB" x11Support)
     (lib.cmakeBool "ENABLE_XCB_RANDR" x11Support)
