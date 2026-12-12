From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ocrfeeder: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:05 +0000
Message-ID: <601097.patch.83b5faccb28b@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/83b5faccb28bf12dbebaa9be3ce91ce0be072ca9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrfeeder/package.nix | 29 +++++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index 623ae417237f..939cec38d738 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -17,6 +17,19 @@
   extraOcrEngines ? [ ], # other supported engines are: ocrad gocr cuneiform
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      pyenchant
+      sane
+      pillow
+      reportlab
+      odfpy
+      pygobject3
+      standard-imghdr
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocrfeeder";
   version = "0.8.5";
@@ -26,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sD0qWUndguJzTw0uy0FIqupFf4OX6dTFvcd+Mz+8Su0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
@@ -33,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     itstool
     libxml2
     gobject-introspection
+    pythonEnv # AM_PATH_PYTHON and AX_PYTHON_MODULE checks
   ];
 
   postPatch = ''
@@ -47,17 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     goocanvas_2
     gtkspell3
     isocodes
-    (python3.withPackages (
-      ps: with ps; [
-        pyenchant
-        sane
-        pillow
-        reportlab
-        odfpy
-        pygobject3
-        standard-imghdr
-      ]
-    ))
+    pythonEnv
   ];
   patches = [
     # Compiles, but doesn't launch without this, see:
