From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] xdg-desktop-portal-cosmic: use libcosmicAppHook
Date: Sat, 01 Feb 2025 08:21:49 +0000
Message-ID: <378470.patch.fcea0b3b579b@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/fcea0b3b579b64842690a07a6dfac28748074ff0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-cosmic/package.nix  | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 32802ddbd60b..286cc25bac9c 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -2,13 +2,11 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  gst_all_1,
-  libgbm,
+  libcosmicAppHook,
   pkg-config,
-  libglvnd,
-  libxkbcommon,
+  libgbm,
   pipewire,
-  wayland,
+  gst_all_1,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,27 +29,17 @@ rustPlatform.buildRustPackage rec {
   separateDebugInfo = true;
 
   nativeBuildInputs = [
+    libcosmicAppHook
     rustPlatform.bindgenHook
     pkg-config
   ];
+
   buildInputs = [
-    libglvnd
-    libxkbcommon
     libgbm
     pipewire
-    wayland
   ];
-  checkInputs = [ gst_all_1.gstreamer ];
 
-  # Force linking to libEGL, which is always dlopen()ed, and to
-  # libwayland-client, which is always dlopen()ed except by the
-  # obscure winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
-    "-Wl,--push-state,--no-as-needed"
-    "-lEGL"
-    "-lwayland-client"
-    "-Wl,--pop-state"
-  ];
+  checkInputs = [ gst_all_1.gstreamer ];
 
   postInstall = ''
     mkdir -p $out/share/{dbus-1/services,icons,xdg-desktop-portal/portals}
