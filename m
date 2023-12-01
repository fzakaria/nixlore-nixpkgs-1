From: "5225225" <5225225@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: use wrapGAppsHook to fix swaybar svg icons
Date: Fri, 01 Dec 2023 23:46:22 +0000
Message-ID: <271554.patch.929ebba5e169@nixpkgs.nixlore.dev>
In-Reply-To: <271554@nixpkgs.nixlore.dev>
References: <271554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271554/commits/929ebba5e169e68646cbcb2d7f2bd94e8dfd7872
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 38fa09e86f70..1f61af4bf943 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -2,7 +2,7 @@
 , meson, ninja, pkg-config, wayland-scanner, scdoc
 , libGL, wayland, libxkbcommon, pcre2, json_c, libevdev
 , pango, cairo, libinput, gdk-pixbuf, librsvg
-, wlroots, wayland-protocols, libdrm
+, wlroots, wayland-protocols, libdrm, wrapGAppsHook
 , nixosTests
 # Used by the NixOS module:
 , isNixOS ? false
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    meson ninja pkg-config wayland-scanner scdoc
+    meson ninja pkg-config wayland-scanner scdoc wrapGAppsHook
   ];
 
   buildInputs = [
