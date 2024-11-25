From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: build against system lcms2
Date: Mon, 25 Nov 2024 16:25:08 +0000
Message-ID: <359039.patch.529e1f484184@nixpkgs.nixlore.dev>
In-Reply-To: <359039@nixpkgs.nixlore.dev>
References: <359039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359039/commits/529e1f484184b6a02ff1fee999d335c461bc1532
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prevent accidentally building against vendored libs.
Fixes build of pkgsMusl.libjxl.

Change-Id: I8f1cba112991b47f0951acc2a2471757a9c440bb
---
 pkgs/by-name/li/libjxl/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 2bd30ddda8e2..57f4ab170faf 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -104,6 +104,9 @@ stdenv.mkDerivation rec {
     # Use our version of gtest
     "-DJPEGXL_FORCE_SYSTEM_GTEST=ON"
 
+    "-DJPEGXL_ENABLE_SKCMS=OFF"
+    "-DJPEGXL_FORCE_SYSTEM_LCMS2=ON"
+
     # TODO: Update this package to enable this (overridably via an option):
     # Viewer tools for evaluation.
     # "-DJPEGXL_ENABLE_VIEWERS=ON"
@@ -121,6 +124,13 @@ stdenv.mkDerivation rec {
   # the second substitution fix regex for a2x script
   # https://github.com/libjxl/libjxl/pull/3842
   postPatch = ''
+    # Make sure we do not accidentally build against some of the vendored dependencies
+    # If it asks you to "run deps.sh to fetch the build dependencies", then you are probably missing a JPEGXL_FORCE_SYSTEM_* flag
+    (
+      shopt -s extglob
+      rm -rf third_party/!(sjpeg)/
+    )
+
     substituteInPlace plugins/gdk-pixbuf/jxl.thumbnailer \
       --replace '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
     substituteInPlace CMakeLists.txt \
