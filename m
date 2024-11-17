From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pugl: fix x86_64-darwin build
Date: Sun, 17 Nov 2024 06:48:18 +0000
Message-ID: <356644.patch.a3e0c8cd6e93@nixpkgs.nixlore.dev>
In-Reply-To: <356644@nixpkgs.nixlore.dev>
References: <356644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356644/commits/a3e0c8cd6e931866171117a2bee17e38159d29fc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pugl/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pu/pugl/package.nix b/pkgs/by-name/pu/pugl/package.nix
index 2af38bb31d1b..4887bcad63eb 100644
--- a/pkgs/by-name/pu/pugl/package.nix
+++ b/pkgs/by-name/pu/pugl/package.nix
@@ -15,6 +15,7 @@
   sphinx,
   sphinxygen,
   ninja,
+  apple-sdk_11,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,16 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.sphinx-lv2-theme
   ];
 
-  buildInputs = [
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXrandr
-    libGL
-    vulkan-loader
-    vulkan-headers
-    xorg.libXext
-    cairo
-  ];
+  buildInputs =
+    [
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXrandr
+      libGL
+      vulkan-loader
+      vulkan-headers
+      xorg.libXext
+      cairo
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+    ];
 
   meta = {
     homepage = "https://github.com/lv2/pugl";
