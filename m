From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cosmic-store: refactor
Date: Wed, 26 Feb 2025 20:41:12 +0000
Message-ID: <385376.patch.4475f092f2e2@nixpkgs.nixlore.dev>
In-Reply-To: <385376@nixpkgs.nixlore.dev>
References: <385376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385376/commits/4475f092f2e286d0654bcb89f32310f5232419c4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use libcosmicAppHook
- Disable just check
- Remove with lib from meta
- Remove fetchSubmodules = true from fetchFromGitHub (unnecessary)
- Remove unneeded dependencies
---
 pkgs/by-name/co/cosmic-store/package.nix | 74 +++++-------------------
 1 file changed, 15 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index f818ce84fdf4..855f5af61fab 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -2,25 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
   rustPlatform,
-  appstream,
-  makeBinaryWrapper,
-  cosmic-icons,
-  glib,
-  just,
+  libcosmicAppHook,
   pkg-config,
-  libglvnd,
-  libxkbcommon,
-  libinput,
-  fontconfig,
+  just,
+  glib,
   flatpak,
-  freetype,
   openssl,
-  wayland,
-  xorg,
-  vulkan-loader,
-  vulkan-validation-layers,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,7 +21,6 @@ rustPlatform.buildRustPackage rec {
     repo = "cosmic-store";
     tag = "epoch-${version}";
     hash = "sha256-ce7PaHBhRFUoujAS6j10XWbD2PxzK6XXIk/ENclT1iY=";
-    fetchSubmodules = true;
   };
 
   useFetchCargoVendor = true;
@@ -45,25 +33,17 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     just
     pkg-config
-    makeBinaryWrapper
+    libcosmicAppHook
   ];
+
   buildInputs = [
-    appstream
     glib
-    libxkbcommon
-    libinput
-    libglvnd
-    fontconfig
     flatpak
-    freetype
     openssl
-    xorg.libX11
-    wayland
-    vulkan-loader
-    vulkan-validation-layers
   ];
 
   dontUseJustBuild = true;
+  dontUseJustCheck = true;
 
   justFlags = [
     "--set"
@@ -74,47 +54,23 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-store"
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
-    wrapProgram "$out/bin/cosmic-store" \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          xorg.libX11
-          xorg.libXcursor
-          xorg.libXi
-          xorg.libXrandr
-          libxkbcommon
-          vulkan-loader
-        ]
-      }
-  '';
-
-  env.VERGEN_GIT_COMMIT_DATE = "2025-02-21";
-  env.VERGEN_GIT_SHA = src.rev;
+  env = {
+    VERGEN_GIT_COMMIT_DATE = "2025-02-21";
+    VERGEN_GIT_SHA = src.rev;
+  };
 
   passthru = {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/cosmic-store";
     description = "App Store for the COSMIC Desktop Environment";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
       ahoneybun
       nyabinary
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
