From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscenegraph: guard pcre behind collada support
Date: Mon, 26 May 2025 11:03:53 +0000
Message-ID: <411085.patch.3f8d6596fa5e@nixpkgs.nixlore.dev>
In-Reply-To: <411085@nixpkgs.nixlore.dev>
References: <411085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411085/commits/3f8d6596fa5eec7befe517d5df95828aa6eb57e9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per upstream, pcre is only required for collada support [1].
Therefore, it makes little sense to include pcre (an EOL library) in the default build.

[1] https://github.com/openscenegraph/OpenSceneGraph/blob/2e4ae2ea94595995c1fc56860051410b0c0be605/CMakeModules/FindCOLLADA.cmake#L222-L256
---
 pkgs/by-name/op/openscenegraph/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index ef95cbcdb125..e4c12742965b 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation rec {
     ++ [
       glib
       libxml2
-      pcre
       zlib
     ]
     ++ lib.optional jpegSupport libjpeg
@@ -98,7 +97,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional tiffSupport libtiff
     ++ lib.optional gdalSupport gdal
     ++ lib.optional curlSupport curl
-    ++ lib.optional colladaSupport opencollada
+    ++ lib.optionals colladaSupport [
+      opencollada
+      pcre
+    ]
     ++ lib.optional opencascadeSupport opencascade-occt
     ++ lib.optional ffmpegSupport ffmpeg
     ++ lib.optional nvttSupport nvidia-texture-tools
