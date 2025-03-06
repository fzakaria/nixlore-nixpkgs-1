From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cosmic-term: use libcosmicAppHook
Date: Thu, 06 Mar 2025 19:04:54 +0000
Message-ID: <387686.patch.ab6978130dd3@nixpkgs.nixlore.dev>
In-Reply-To: <387686@nixpkgs.nixlore.dev>
References: <387686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387686/commits/ab6978130dd319b8dfa3bc36a143dd8ec8a94c92
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 30 ++-----------------------
 1 file changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 6191dd292e86..18008e7a3012 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -5,16 +5,10 @@
   fetchFromGitHub,
   pkg-config,
   just,
+  libcosmicAppHook,
   fontconfig,
   freetype,
-  libglvnd,
   libinput,
-  libxkbcommon,
-  makeBinaryWrapper,
-  vulkan-loader,
-  wayland,
-  cosmic-icons,
-  xorg,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -41,18 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     just
     pkg-config
-    makeBinaryWrapper
+    libcosmicAppHook
   ];
 
   buildInputs = [
     fontconfig
     freetype
-    libglvnd
     libinput
-    libxkbcommon
-    vulkan-loader
-    wayland
-    xorg.libX11
   ];
 
   dontUseJustBuild = true;
@@ -67,21 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-term"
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
-  postInstall = ''
-    wrapProgram "$out/bin/cosmic-term" \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
-  '';
-
   meta = {
     homepage = "https://github.com/pop-os/cosmic-term";
     description = "Terminal for the COSMIC Desktop Environment";
