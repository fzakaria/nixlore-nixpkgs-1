From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] cosmic-workspaces-epoch: use libcosmicAppHook
Date: Thu, 20 Mar 2025 15:26:02 +0000
Message-ID: <391588.patch.4f980464da80@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/4f980464da80bb662809c872e2d2d2a2295f816c
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-workspaces-epoch/package.nix    | 22 +++++--------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
index 0dbfd77be359..5050781bcad2 100644
--- a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
+++ b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
@@ -2,13 +2,11 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  libcosmicAppHook,
   pkg-config,
-  libxkbcommon,
   libinput,
-  libglvnd,
   libgbm,
   udev,
-  wayland,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,15 +25,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   separateDebugInfo = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    libcosmicAppHook
+  ];
 
   buildInputs = [
-    libxkbcommon
     libinput
-    libglvnd
     libgbm
     udev
-    wayland
   ];
 
   postInstall = ''
@@ -44,16 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp data/*.svg $out/share/icons/hicolor/scalable/apps/
   '';
 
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
   meta = {
     homepage = "https://github.com/pop-os/cosmic-workspaces-epoch";
     description = "Workspaces Epoch for the COSMIC Desktop Environment";
