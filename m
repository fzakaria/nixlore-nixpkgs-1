From: "ccritter" <19559103+ccritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nice-dcv-client: 2021.2.3797 -> 2024.0.8004
Date: Sun, 01 Jun 2025 02:48:54 +0000
Message-ID: <412817.patch.a7cba74d61ab@nixpkgs.nixlore.dev>
In-Reply-To: <412817@nixpkgs.nixlore.dev>
References: <412817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412817/commits/a7cba74d61ab04af30e6f8672d8c09fd5d714a5b
X-GitHub-Login: ccritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.aws.amazon.com/dcv/latest/adminguide/doc-history-release-notes.html#dcv-2024-0-19030-1
---
 pkgs/by-name/ni/nice-dcv-client/package.nix | 151 +++++++++++++-------
 1 file changed, 103 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
index 5d2fcbb4e01a..318e3fef4f5e 100644
--- a/pkgs/by-name/ni/nice-dcv-client/package.nix
+++ b/pkgs/by-name/ni/nice-dcv-client/package.nix
@@ -1,82 +1,137 @@
 {
-  lib,
-  stdenv,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  cyrus_sasl,
+  dpkg,
   fetchurl,
+  ffmpeg,
+  gdk-pixbuf,
   glib,
-  libX11,
+  glibc,
+  glib-networking,
   gst_all_1,
+  gtk4,
+  icu74,
+  jbigkit,
+  lib,
   libepoxy,
-  pango,
-  cairo,
-  gdk-pixbuf,
-  e2fsprogs,
-  libkrb5,
+  libfido2,
+  libgcc,
+  libgudev,
+  libjpeg,
+  libpng,
+  libproxy,
+  libpulseaudio,
+  librsvg,
+  libsoup_3,
   libva,
+  libvdpau,
+  lz4,
   openssl,
+  pango,
   pcsclite,
-  gtk3,
-  libselinux,
-  libxml2,
-  libffi,
-  python3Packages,
-  cpio,
-  autoPatchelfHook,
-  wrapGAppsHook3,
+  protobufc,
+  stdenv,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
   pname = "nice-dcv-client";
-  version = "2021.2.3797-1";
+  version = "2024.0.8004-1";
   src = fetchurl {
-    url = "https://d1uj6qtbmh3dt5.cloudfront.net/2021.2/Clients/nice-dcv-viewer-${version}.el8.x86_64.rpm";
-    sha256 = "sha256-iLz25SB5v7ghkAZOMGPmpNaPihd8ikzCQS//r1xBNRU=";
+    url = "https://d1uj6qtbmh3dt5.cloudfront.net/2024.0/Clients/nice-dcv-viewer_${version}_amd64.ubuntu2404.deb";
+    sha256 = "sha256-yCVbwh1C3sq5sSv9JEMCG9J3NOipdZFutmrA3Jn7fps=";
   };
 
+  postPhases = [ "finalPhase" ];
+
   nativeBuildInputs = [
     autoPatchelfHook
-    wrapGAppsHook3
-    python3Packages.rpm
+    dpkg
+    wrapGAppsHook4
   ];
-  unpackPhase = ''
-    rpm2cpio $src | ${cpio}/bin/cpio -idm
-  '';
 
   buildInputs = [
-    libselinux
-    libkrb5
-    libxml2
-    libva
-    e2fsprogs
-    libX11
-    openssl
-    pcsclite
-    gtk3
     cairo
-    libepoxy
-    pango
+    cups
+    cyrus_sasl
+    ffmpeg.lib
     gdk-pixbuf
+    glib
+    glibc
+    glib-networking
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gtk4
+    icu74
+    jbigkit
+    libepoxy
+    libfido2
+    libgcc.lib
+    libgudev
+    libjpeg
+    libpng
+    libproxy
+    libpulseaudio
+    librsvg
+    libsoup_3
+    libva
+    libvdpau
+    lz4.lib
+    openssl
+    pango
+    pcsclite
+    protobufc.lib
   ];
 
   installPhase = ''
-    mkdir -p $out/bin/
-    mkdir -p $out/lib64/
-    mv usr/bin/dcvviewer $out/bin/dcvviewer
-    mv usr/lib64/* $out/lib64/
-    mkdir -p $out/libexec/dcvviewer
-    mv usr/libexec/dcvviewer/dcvviewer $out/libexec/dcvviewer/dcvviewer
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $out/libexec/dcvviewer/dcvviewer
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/share $out/share
+    cp -r usr/bin $out/bin
+
+    mkdir -p $out/lib/x86_64-linux-gnu/dcvviewer
+    cp usr/lib/x86_64-linux-gnu/dcvviewer/dcvviewer $out/lib/x86_64-linux-gnu/dcvviewer
+    cp usr/lib/x86_64-linux-gnu/dcvviewer/libdcv.so $out/lib/x86_64-linux-gnu/dcvviewer
+
+    mkdir -p $out/lib/x86_64-linux-gnu/dcvviewer/gio/modules
+    cp usr/lib/x86_64-linux-gnu/dcvviewer/gio/modules/libgioopenssl.so $out/lib/x86_64-linux-gnu/dcvviewer/gio/modules
+
+    mkdir -p $out/lib/x86_64-linux-gnu/dcvviewer/gdk-pixbuf-2.0/2.10.0
+    cp -r usr/lib/x86_64-linux-gnu/dcvviewer/gdk-pixbuf-2.0/2.10.0/loaders $out/lib/x86_64-linux-gnu/dcvviewer/gdk-pixbuf-2.0/2.10.0
+
     # Fix the wrapper script to have the right basedir.
     sed -i "s#basedir=/usr#basedir=$out#" $out/bin/dcvviewer
-    mv usr/share $out/
 
-    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+    # Remove all the extra env vars that we'll be patching in
+    sed -i "/export GIO_EXTRA_MODULES/d" $out/bin/dcvviewer
+    sed -i "/export GST_PLUGIN_SYSTEM_PATH/d" $out/bin/dcvviewer
+    sed -i "/export GST_PLUGIN_SCANNER/d" $out/bin/dcvviewer
+    sed -i "/export DCV_SASL_PLUGIN_DIR/d" $out/bin/dcvviewer
+    sed -i "/export GTK_PATH/d" $out/bin/dcvviewer
+    sed -i "/export PANGO_LIBDIR/d" $out/bin/dcvviewer
+
+    gtk4-update-icon-cache -t $out/share/icons/hicolor
+    glib-compile-schemas $out/share/glib-2.0/schemas
+    glib-compile-schemas $out/share/dcvviewer/schemas
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GIO_EXTRA_MODULES : "$out/lib/x86_64-linux-gnu/dcvviewer/gio/modules"
+      --prefix DCV_SASL_PLUGIN_DIR : "${lib.getLib cyrus_sasl}/lib/sasl2"
+      --prefix PANGO_LIBDIR : "${lib.getLib pango}/lib"
+    )
+  '';
 
-    # we already ship libffi.so.7
-    ln -s ${lib.getLib libffi}/lib/libffi.so $out/lib64/libffi.so.6
+  finalPhase = ''
+    gdk-pixbuf-query-loaders $out/lib/x86_64-linux-gnu/dcvviewer/gdk-pixbuf-2.0/2.10.0/loaders/*.so > $out/lib/x86_64-linux-gnu/dcvviewer/gdk-pixbuf-2.0/2.10.0/loaders.cache
   '';
 
   meta = with lib; {
