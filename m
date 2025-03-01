From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] xdg-desktop-portal-cosmic: use libcosmicAppHook
Date: Sat, 01 Mar 2025 20:18:18 +0000
Message-ID: <386198.patch.1f062083d3cd@nixpkgs.nixlore.dev>
In-Reply-To: <386198@nixpkgs.nixlore.dev>
References: <386198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386198/commits/1f062083d3cd75ed4b466f8c9cc67d39f4a0ce68
X-GitHub-Login: HeitorAugustoLN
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
