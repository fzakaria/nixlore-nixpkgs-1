From: "TakodaS" <austen.bolitho@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update waypipe to version 10.0
Date: Sun, 12 Jan 2025 15:03:15 +0000
Message-ID: <373212.patch.94cde4b3e53c@nixpkgs.nixlore.dev>
In-Reply-To: <373212@nixpkgs.nixlore.dev>
References: <373212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373212/commits/94cde4b3e53c2c0bf2c1da58ae7abc42487580ed
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added cargo meson build as waypipe now uses rust

use tagged version instead of master
---
 pkgs/by-name/wa/waypipe/package.nix | 47 +++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 05985b54e053..3233a73cc792 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -1,50 +1,79 @@
 {
   lib,
-  stdenv,
+  rustPlatform,
   fetchFromGitLab,
   meson,
   ninja,
   pkg-config,
   scdoc,
-  libgbm,
+  mesa,
   lz4,
   zstd,
   ffmpeg,
   libva,
+  cargo,
+  rustc,
+  git,
+  vulkan-headers,
+  vulkan-loader,
+  shaderc,
+  vulkan-tools,
+  llvmPackages,
+  autoPatchelfHook,
   wayland,
   wayland-scanner,
+  rust-bindgen,
+  egl-wayland,
 }:
-
-stdenv.mkDerivation rec {
+llvmPackages.stdenv.mkDerivation rec {
   pname = "waypipe";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "waypipe";
-    rev = "v${version}";
-    hash = "sha256-DW+WWwuav0lxnoV55L8RrX0enRURRnHMljtwEC0+9t4=";
+    tag = "v${version}";
+    hash = "sha256-OV0FHieHce83W2O379VpGmUMrtID7NdtIrxIe+IJfF0=";
+  };
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit pname version src;
+    hash = "sha256-pC1m1P4wJOT3jARGlpc86u7GdyPXX+YHsFLOcWRqdxI=";
   };
 
   strictDeps = true;
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     scdoc
+    cargo
+    git
+    vulkan-headers
+    vulkan-loader
+    shaderc
+    rustc
     wayland-scanner
+    rustPlatform.cargoSetupHook
+    autoPatchelfHook
+    rust-bindgen
   ];
   buildInputs = [
     # Optional dependencies:
-    libgbm
+    mesa
     lz4
     zstd
     ffmpeg
     libva
-
+    vulkan-headers
+  ];
+  runtimeDependencies = [
+    vulkan-tools
+    vulkan-loader
     wayland
+    egl-wayland
   ];
 
   meta = with lib; {
