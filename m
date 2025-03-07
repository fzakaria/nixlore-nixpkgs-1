From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: Enable support for venus backend
Date: Fri, 07 Mar 2025 18:28:07 +0000
Message-ID: <387977.patch.f877538c06e6@nixpkgs.nixlore.dev>
In-Reply-To: <387977@nixpkgs.nixlore.dev>
References: <387977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387977/commits/f877538c06e69a130534a46358c54ba2d8912814
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows use of vulkan via mesa virtio_vulkan driver in the VM
---
 pkgs/by-name/vi/virglrenderer/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index fc9f165f6369..e1c463d3cc4c 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -13,6 +13,9 @@
   libgbm,
   vaapiSupport ? !stdenv.hostPlatform.isDarwin,
   libva,
+  withVenus ? !stdenv.hostPlatform.isDarwin,
+  vulkan-headers,
+  vulkan-loader,
   gitUpdater,
 }:
 
@@ -28,26 +31,26 @@ stdenv.mkDerivation rec {
   separateDebugInfo = true;
 
   buildInputs =
-    [
-      libepoxy
-    ]
-    ++ lib.optionals vaapiSupport [ libva ]
+    [ libepoxy ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libGLU
       libX11
       libdrm
       libgbm
-    ];
+    ]
+    ++ lib.optionals vaapiSupport [ libva ]
+    ++ lib.optionals withVenus [ vulkan-loader ];
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     python3
-  ];
+  ] ++ lib.optionals withVenus [ vulkan-headers ];
 
   mesonFlags = [
     (lib.mesonBool "video" vaapiSupport)
+    (lib.mesonBool "venus" withVenus)
   ];
 
   passthru = {
