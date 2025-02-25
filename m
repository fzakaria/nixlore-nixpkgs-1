From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcosmicAppHook: prefer `stdenv.hostPlatform.isDarwin`
Date: Tue, 25 Feb 2025 23:31:05 +0000
Message-ID: <385120.patch.9090691089d7@nixpkgs.nixlore.dev>
In-Reply-To: <385120@nixpkgs.nixlore.dev>
References: <385120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385120/commits/9090691089d7eb6ea32a56447f0ff95028eff642
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcosmicAppHook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index d7e177c42cf3..6bd2012495cf 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -38,7 +38,7 @@ makeSetupHook {
       xorg.libXi
       xorg.libxcb
     ]
-    ++ lib.optionals (!stdenv.isDarwin) [
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       wayland
       vulkan-loader
     ];
@@ -64,7 +64,7 @@ makeSetupHook {
         # for x11rb
         "xcb"
       ]
-      ++ lib.optionals (!stdenv.isDarwin) [
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
         # for wgpu-hal, wayland-sys
         "wayland-client"
         # for wgpu-hal
