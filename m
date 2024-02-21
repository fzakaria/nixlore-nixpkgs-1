From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] jasper: use the GLUT framework on macOS
Date: Wed, 21 Feb 2024 12:26:38 +0000
Message-ID: <290421.patch.829f27eb0c7e@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421/commits/829f27eb0c7ec5548eb507492c3cbfa12aa9afbc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are probably more cases like this; it might be good to have a
top‐level glut package that resolves to either GLUT or freeglut
depending on platform?
---
 pkgs/by-name/ja/jasper/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index 29fd8fd5a9e6..b3f59aa816a0 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -5,6 +5,7 @@
 , libGL
 , libheif
 , libjpeg
+, darwin
 , pkg-config
 , stdenv
 , enableHEIFCodec ? true
@@ -35,10 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
     libheif
   ] ++ lib.optionals enableJPGCodec [
     libjpeg
-  ] ++ lib.optionals enableOpenGL [
-    freeglut
-    libGL
-  ];
+  ] ++ lib.optionals enableOpenGL (
+    if stdenv.hostPlatform.isDarwin then [
+      darwin.apple_sdk.frameworks.OpenGL
+      darwin.apple_sdk.frameworks.GLUT
+      darwin.apple_sdk.frameworks.Cocoa
+    ] else [
+      libGL
+      freeglut
+    ]
+  );
 
   # Since "build" already exists and is populated, cmake tries to use it,
   # throwing uncomprehensible error messages...
