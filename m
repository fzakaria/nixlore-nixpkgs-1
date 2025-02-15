From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: enable venus and DRM native context support
Date: Sat, 15 Feb 2025 10:51:16 +0000
Message-ID: <382283.patch.d082fd731281@nixpkgs.nixlore.dev>
In-Reply-To: <382283@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283/commits/d082fd731281c6a09de798ddde34cdac6e42c9d5
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Venus is currently required for Vulkan support in Virtio-GPU. DRM native
context will allow using the native Mesa drivers in the guest, improving
support and performance; support in QEMU (on the host) and Mesa (on the guest)
is required and not in upstream releases yet.

Fixes: https://github.com/NixOS/nixpkgs/issues/379454
---
 pkgs/by-name/vi/virglrenderer/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index fc9f165f6369..f949538cff57 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -11,8 +11,12 @@
   libX11,
   libdrm,
   libgbm,
+  nativeContextSupport ? stdenv.hostPlatform.isLinux,
   vaapiSupport ? !stdenv.hostPlatform.isDarwin,
   libva,
+  vulkanSupport ? stdenv.hostPlatform.isLinux,
+  vulkan-headers,
+  vulkan-loader,
   gitUpdater,
 }:
 
@@ -32,6 +36,10 @@ stdenv.mkDerivation rec {
       libepoxy
     ]
     ++ lib.optionals vaapiSupport [ libva ]
+    ++ lib.optionals vulkanSupport [
+      vulkan-headers
+      vulkan-loader
+    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libGLU
       libX11
@@ -46,9 +54,14 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  mesonFlags = [
-    (lib.mesonBool "video" vaapiSupport)
-  ];
+  mesonFlags =
+    [
+      (lib.mesonBool "video" vaapiSupport)
+      (lib.mesonBool "venus" vulkanSupport)
+    ]
+    ++ lib.optionals nativeContextSupport [
+      (lib.mesonOption "drm-renderers" "amdgpu-experimental,msm")
+    ];
 
   passthru = {
     updateScript = gitUpdater {
