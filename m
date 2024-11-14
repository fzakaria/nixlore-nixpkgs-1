From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-loader: format, add option to enable or disable x11 support
Date: Thu, 14 Nov 2024 17:40:22 +0000
Message-ID: <355949.patch.d4e9241a58f6@nixpkgs.nixlore.dev>
In-Reply-To: <355949@nixpkgs.nixlore.dev>
References: <355949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355949/commits/d4e9241a58f63b6ec922434469452e00af7fa0f5
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index d15176cd6ef5..96ad2fa8407e 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -12,6 +12,7 @@
   moltenvk,
   vulkan-headers,
   addDriverRunpath,
+  enableX11 ? stdenv.hostPlatform.isLinux,
   testers,
 }:
 
@@ -43,15 +44,21 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs =
     [ vulkan-headers ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
+    ++ lib.optionals enableX11 [
       libX11
       libxcb
       libXrandr
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       wayland
     ];
 
   cmakeFlags =
-    [ "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include" ]
+    [
+      "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include"
+      (lib.cmakeBool "BUILD_WSI_XCB_SUPPORT" enableX11)
+      (lib.cmakeBool "BUILD_WSI_XLIB_SUPPORT" enableX11)
+    ]
     ++ lib.optional stdenv.hostPlatform.isDarwin "-DSYSCONFDIR=${moltenvk}/share"
     ++ lib.optional stdenv.hostPlatform.isLinux "-DSYSCONFDIR=${addDriverRunpath.driverLink}/share"
     ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-DUSE_GAS=OFF";
