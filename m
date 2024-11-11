From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] monado: Make tracy support optional
Date: Mon, 11 Nov 2024 19:39:52 +0000
Message-ID: <355256.patch.cd7c4009f1df@nixpkgs.nixlore.dev>
In-Reply-To: <355256@nixpkgs.nixlore.dev>
References: <355256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355256/commits/cd7c4009f1dfb2084055006ad2654f255e49ba6f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monado/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index f65a83c3d601..f9804ab93557 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -59,6 +59,9 @@
   # instead of via the monado-service program. For more information see:
   # https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
 , serviceSupport ? true
+  # Set to 'true' to add support for profiling with Tracy. For more information see:
+  # https://gitlab.freedesktop.org/monado/monado/-/blob/main/doc/tracing-tracy.md
+, enableTracy ? false
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -84,11 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "XRT_FEATURE_SERVICE" serviceSupport)
     (lib.cmakeBool "XRT_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)
-    (lib.cmakeBool "XRT_HAVE_TRACY" true)
-    (lib.cmakeBool "XRT_FEATURE_TRACING" true)
     (lib.cmakeBool "XRT_HAVE_STEAM" true)
     (lib.optionals enableCuda "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}")
-  ];
+  ] ++ (lib.optionals enableTracy [ 
+    (lib.cmakeBool "XRT_FEATURE_TRACING" true)
+    (lib.cmakeBool "XRT_HAVE_TRACY" true)
+  ]);
 
   buildInputs = [
     bluez
@@ -124,7 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     SDL2
     shaderc
-    tracy
     udev
     vulkan-headers
     vulkan-loader
@@ -133,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
     zlib
     zstd
-  ];
+  ] ++ (lib.optionals enableTracy [ tracy ]);
 
   # known disabled drivers/features:
   #  - DRIVER_DEPTHAI - Needs depthai-core https://github.com/luxonis/depthai-core (See https://github.com/NixOS/nixpkgs/issues/292618)
