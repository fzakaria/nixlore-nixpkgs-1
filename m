From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_59/66]_gst=5Fall=5F1.gst-plugins-bad:_1.24.10_=E2=86=92_?= =?utf-8?q?1.26.0?=
Date: Thu, 27 Mar 2025 16:32:13 +0000
Message-ID: <393771.patch.227287362466@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/2272873624663260027d3f63e41aa39928483794
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update https://gstreamer.freedesktop.org/releases/1.26/
- Use `finalAttrs` pattern
- Add `updateScript`

(cherry picked from commit 37248968173f2efae804bd23a2b1271835e1936f)
---
 .../libraries/gstreamer/bad/default.nix       | 41 ++++++++++++++-----
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index d573d2325fba..751554042b32 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -19,6 +19,7 @@
 , opencvSupport ? false
 , opencv4
 , faad2
+, lcevcdec
 , ldacbt
 , liblc3
 , libass
@@ -105,6 +106,7 @@
 , CoreVideo
 , Foundation
 , MediaToolbox
+, directoryListingUpdater
 , enableGplPlugins ? true
 , bluezSupport ? stdenv.hostPlatform.isLinux
 # Causes every application using GstDeviceMonitor to send mDNS queries every 2 seconds
@@ -114,15 +116,18 @@
 , guiSupport ? true
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-bad";
-  version = "1.24.10";
+  version = "1.26.0";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-FwfjEDlQybrtNkqK8roEldaxE/zTbhBi3aX1grj4kE0=";
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-${finalAttrs.version}.tar.xz";
+    hash = "sha256-+Ch6hMX2Y2ilpQ2l+WmZSgLEfyAiD/4coxVBk+Za8hY=";
   };
 
   patches = [
@@ -130,11 +135,14 @@ stdenv.mkDerivation rec {
     (replaceVars ./fix-paths.patch {
       inherit (addDriverRunpath) driverLink;
     })
-    # Add support for newer AJA SDK from next GStreamer release
+
+    # Fix Requires in gstreamer-analytics-1.0.pc
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/8661
     (fetchpatch {
-      url = "https://github.com/GStreamer/gstreamer/commit/d68ac0db571f44cae42b57c876436b3b09df616b.patch";
-      hash = "sha256-ZXwlHzuPT8kUKt5+HkqFH5tzL9l5NusDXImabj4fBbI=";
-      relative = "subprojects/${pname}";
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/571ebf4a15c4486d8851ac2d0c27c513a3c5b435.patch";
+      stripLen = 3;
+      extraPrefix = "";
+      hash = "sha256-gw2q+gzQtF+uLXrdla2tzpJtoXnkuS+Xpin8FP2AfuA=";
     })
   ];
 
@@ -172,6 +180,7 @@ stdenv.mkDerivation rec {
     curl.dev
     fdk_aac
     gsm
+    lcevcdec
     libaom
     libdc1394
     libde265
@@ -269,16 +278,19 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    "-Dglib-asserts=disabled" # asserts should be disabled on stable releases
+    "-Dglib_assert=false" # asserts should be disabled on stable releases
 
     "-Damfcodec=disabled" # Windows-only
+    "-Dandroidmedia=disabled" # Requires Android system.
     "-Davtp=disabled"
+    "-Dcuda-nvmm=disabled"
     "-Ddirectshow=disabled" # Windows-only
     "-Dqt6d3d11=disabled" # Windows-only
     "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
     "-Dzbar=${if enableZbar then "enabled" else "disabled"}"
     "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
     "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support
+    "-Dlcevcencoder=disabled" # not packaged in nixpkgs as of writing
     "-Dmagicleap=disabled" # required `ml_audio` library not packaged in nixpkgs as of writing
     "-Dmsdk=disabled" # not packaged in nixpkgs as of writing / no Windows support
     # As of writing, with `libmpcdec` in `buildInputs` we get
@@ -292,9 +304,12 @@ stdenv.mkDerivation rec {
     # is needed, and then patching upstream to find it (though it probably
     # already works on Arch?).
     "-Dmusepack=disabled"
+    "-Dnvcomp=disabled"
+    "-Dnvdswrapper=disabled"
     "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
     "-Dopensles=disabled" # not packaged in nixpkgs as of writing
     "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
+    "-Dsvtjpegxs=disabled" # not packaged in nixpkgs as of writing
     "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
     "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
     "-Dvoamrwbenc=disabled" # required `vo-amrwbenc` library not packaged in nixpkgs as of writing
@@ -369,6 +384,10 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 20 out of 58 tests, expensive
 
+  passthru = {
+    updateScript = directoryListingUpdater { };
+  };
+
   meta = with lib; {
     description = "GStreamer Bad Plugins";
     mainProgram = "gst-transcoder-1.0";
@@ -383,4 +402,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ matthewbauer ];
   };
-}
+})
