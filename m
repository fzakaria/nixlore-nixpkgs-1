From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cosmic-player: refactor
Date: Wed, 26 Feb 2025 19:49:17 +0000
Message-ID: <385360.patch.f622612445a7@nixpkgs.nixlore.dev>
In-Reply-To: <385360@nixpkgs.nixlore.dev>
References: <385360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385360/commits/f622612445a7dc79e96ec3d98b21299f585ccdd7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-player/package.nix | 51 ++++-------------------
 1 file changed, 9 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 4a5994200067..f620b113b84c 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -1,22 +1,17 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
+  libcosmicAppHook,
+  just,
+  pkg-config,
   alsa-lib,
   ffmpeg,
   glib,
   gst_all_1,
-  just,
-  pkg-config,
-  libxkbcommon,
-  stdenv,
-  cosmic-icons,
   libglvnd,
   libgbm,
-  wayland,
-  xorg,
-  vulkan-loader,
-  makeBinaryWrapper,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,8 +20,8 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "pop-os";
-    repo = pname;
-    rev = "epoch-${version}";
+    repo = "cosmic-player";
+    tag = "epoch-${version}";
     hash = "sha256-Ebjj+C+yLCRomZy2W8mYDig1pv7aQcD3A9V2M53RM5U=";
   };
 
@@ -40,7 +35,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     just
     pkg-config
-    makeBinaryWrapper
+    libcosmicAppHook
+    rustPlatform.bindgenHook
   ];
 
   # Largely based on lilyinstarlight's work linked below
@@ -54,15 +50,12 @@ rustPlatform.buildRustPackage rec {
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
-    libxkbcommon
     libgbm
-    wayland
-    vulkan-loader
-    xorg.libX11
     libglvnd
   ];
 
   dontUseJustBuild = true;
+  dontUseJustCheck = true;
 
   justFlags = [
     "--set"
@@ -73,32 +66,6 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-player"
   ];
 
-  # Force linking to libEGL, which is always dlopen()ed, and to
-  # libwayland-client, which is always dlopen()ed except by the
-  # obscure winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
-    "-Wl,--push-state,--no-as-needed"
-    "-lEGL"
-    "-lwayland-client"
-    "-Wl,--pop-state"
-  ];
-
-  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
-  postInstall = ''
-    wrapProgram "$out/bin/cosmic-player" \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          xorg.libX11
-          xorg.libXcursor
-          xorg.libXi
-          vulkan-loader
-          libxkbcommon
-          wayland
-        ]
-      }
-  '';
-
   meta = {
     homepage = "https://github.com/pop-os/cosmic-player";
     description = "Media player for the COSMIC Desktop Environment";
