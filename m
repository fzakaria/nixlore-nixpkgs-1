From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] waypipe: cleanup dependencies
Date: Sat, 18 Jan 2025 19:16:26 +0000
Message-ID: <374868.patch.32b117d782a4@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/32b117d782a42d385ac88180e7019b8eec67f373
X-GitHub-Login: jrhahn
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
