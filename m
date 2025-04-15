From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: add complex text support via libraqm
Date: Tue, 15 Apr 2025 13:40:14 +0000
Message-ID: <398867.patch.1b5761e1f227@nixpkgs.nixlore.dev>
In-Reply-To: <398867@nixpkgs.nixlore.dev>
References: <398867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398867/commits/1b5761e1f22760d8136f8a604a7a9a3f0893a5a6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables rendering e.g. ligatures with text. Adding `libraqmSupport`
param as that seems typical for this package.
---
 pkgs/applications/graphics/ImageMagick/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index c04bada3d3ed..eb4060ebd794 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -32,6 +32,8 @@
   libpng,
   liblqr1Support ? true,
   liblqr1,
+  libraqmSupport ? true,
+  libraqm,
   librawSupport ? true,
   libraw,
   librsvgSupport ? !stdenv.hostPlatform.isMinGW,
@@ -136,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional ghostscriptSupport ghostscript
     ++ lib.optional liblqr1Support liblqr1
     ++ lib.optional libpngSupport libpng
+    ++ lib.optional libraqmSupport libraqm
     ++ lib.optional librawSupport libraw
     ++ lib.optional libtiffSupport libtiff
     ++ lib.optional libxml2Support libxml2
