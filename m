From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3: add vulkan-headers/loader to dlopenPropagatedBuildInputs
Date: Wed, 22 Jan 2025 20:33:47 +0000
Message-ID: <375922.patch.c888df5018f5@nixpkgs.nixlore.dev>
In-Reply-To: <375922@nixpkgs.nixlore.dev>
References: <375922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375922/commits/c888df5018f52dd2ae3f29fda9c767e231cb1ebd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5b54a08fee334820638418c610e72afedf5dac4)
---
 pkgs/by-name/sd/sdl3/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 51b45121f514..5e3731e2f99a 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -28,6 +28,8 @@
   systemdLibs,
   testers,
   validatePkgConfig,
+  vulkan-headers,
+  vulkan-loader,
   wayland,
   wayland-scanner,
   xorg,
@@ -136,7 +138,11 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = finalAttrs.dlopenPropagatedBuildInputs;
 
   dlopenPropagatedBuildInputs =
-    lib.optional (openglSupport && !stdenv.hostPlatform.isDarwin) libGL
+    [
+      vulkan-headers
+      vulkan-loader
+    ]
+    ++ lib.optional (openglSupport && !stdenv.hostPlatform.isDarwin) libGL
     ++ lib.optional x11Support xorg.libX11;
 
   cmakeFlags = [
