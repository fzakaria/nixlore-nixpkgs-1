From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] envision: add missing dependencies
Date: Mon, 23 Dec 2024 17:44:28 +0000
Message-ID: <367711.patch.de7a60960219@nixpkgs.nixlore.dev>
In-Reply-To: <367711@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711/commits/de7a60960219b303cc44ad446f9e7ddaf23b9944
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 53ae61a9e937..a09c6c42423e 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -24,7 +24,13 @@ buildFHSEnv {
     ])
     ++ (
       # OpenHMD dependencies
-      pkgs.openhmd.buildInputs ++ pkgs.openhmd.nativeBuildInputs
+      (
+        pkgs.openhmd.buildInputs
+        ++ pkgs.openhmd.nativeBuildInputs
+        ++ (with pkgs; [
+          meson
+        ])
+      )
     )
     ++ (
       # OpenComposite dependencies
@@ -44,6 +50,8 @@ buildFHSEnv {
           xorg.libXrandr
           xorg.libXrender
           xorg.xorgproto
+          SDL2
+          wayland
           # Additional dependencies required for Monado WMR support
           bc
           fmt
@@ -55,6 +63,8 @@ buildFHSEnv {
           lz4.dev
           tbb
           libxkbcommon
+          boost
+          glew
         ])
       )
     )
@@ -69,6 +79,12 @@ buildFHSEnv {
         glib
         libmd
         ninja
+        glslang
+        gst_all_1.gstreamer
+        libdrm
+        openssl
+        openxr-loader
+        vulkan-loader
       ])
       ++ (with pkgs; [
         android-tools # For adb installing WiVRn APKs
