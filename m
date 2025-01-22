From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3: add vulkan-headers/loader to dlopenPropagatedBuildInputs
Date: Wed, 22 Jan 2025 13:24:36 +0000
Message-ID: <375829.patch.f5b54a08fee3@nixpkgs.nixlore.dev>
In-Reply-To: <375829@nixpkgs.nixlore.dev>
References: <375829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375829/commits/f5b54a08fee334820638418c610e72afedf5dac4
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index feaf44783728..9d61925873ad 100644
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
