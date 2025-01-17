From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypipe: cleanup dependencies
Date: Fri, 17 Jan 2025 19:41:39 +0000
Message-ID: <374615.patch.c6c4f8c608e5@nixpkgs.nixlore.dev>
In-Reply-To: <374615@nixpkgs.nixlore.dev>
References: <374615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374615/commits/c6c4f8c608e5717b210d748f1c62bfef29d5a770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 3233a73cc792..0ed176805199 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -44,36 +44,27 @@ llvmPackages.stdenv.mkDerivation rec {
   strictDeps = true;
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
   depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     scdoc
     cargo
-    git
-    vulkan-headers
-    vulkan-loader
-    shaderc
+    shaderc # for glslc
     rustc
     wayland-scanner
     rustPlatform.cargoSetupHook
-    autoPatchelfHook
     rust-bindgen
   ];
+
   buildInputs = [
-    # Optional dependencies:
     mesa
     lz4
     zstd
     ffmpeg
-    libva
     vulkan-headers
-  ];
-  runtimeDependencies = [
-    vulkan-tools
     vulkan-loader
-    wayland
-    egl-wayland
   ];
 
   meta = with lib; {
