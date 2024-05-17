From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] get rid of remaining with* variables
Date: Fri, 17 May 2024 12:01:24 +0000
Message-ID: <312432.patch.40259ce8cd3b@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/40259ce8cd3b05445ffad4f17436eb3dade07f7d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 60 +++++++++++--------
 1 file changed, 34 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2c8258374f83..37001b89b630 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -218,7 +218,7 @@ let
 
           flags = lib.mkOption {
             type = with lib.types; listOf str;
-            default = [ (config.flagPrefix + name) ];
+            default = lib.optionals (!config.internal) [ (config.flagPrefix + name) ];
             description = ''
               Flags to be passed to the configure script for this feature.
             '';
@@ -237,6 +237,10 @@ let
             default = null;
             readOnly = true;
           };
+
+          internal = lib.mkEnableOption "" // lib.mkOption {
+            description = "Whether this flag is internal and does not have a corresponding configureFlag";
+          };
         };
       });
 
@@ -265,7 +269,7 @@ let
             };
             gplv3 = {
               gate = enable.gpl && enable.version3;
-              flags = [ ]; # internal
+              internal = true;
             };
             unfree = {
               enable = false;
@@ -290,7 +294,7 @@ let
             hardcoded-tables = { };
             safe-bitstream-reader = { };
 
-            multithread = { flags = [ ]; };
+            multithread = { internal = true; };
             pthreads = {
               gate = enable.multithread && stdenv.hostPlatform.isUnix;
             };
@@ -320,7 +324,11 @@ let
             };
             qt-faststart = {
               description = "Build qt-faststart executable";
-              flags = [ ]; # Does not have a flag, needs its dir to be passed to make manually
+              internal = true; # Does not have a flag, needs its dir to be passed to make manually
+            };
+            bin-output = {
+              gate = with enable; ffmpeg || ffplay || ffprobe || qt-faststart;
+              internal = true;
             };
 
             # Library flags
@@ -334,6 +342,12 @@ let
               # Ffmpeg > 4 doesn't know about the flag anymore
               versionMax = "5";
             };
+            lib-output = {
+              gate =
+                with enable;
+                avcodec || avdevice || avfilter || avformat || avutil || postproc || swresample || swscale;
+              internal = true;
+            };
 
             avutil = { };
             postproc = { gate = enable.gpl; };
@@ -348,6 +362,15 @@ let
             manpages = { };
             podpages = { };
             txtpages = { };
+            doc-output = {
+              gate = with enable; doc && (htmlpages || podpages || txtpages);
+              description = ''
+                Whether a "doc" output will be produced. Note that
+                {option}`manpages` does not produce a "doc" output because its
+                files go to "man".
+              '';
+              internal = true;
+            };
 
             # Developer flags
             debug = { enable = false; };
@@ -902,21 +925,6 @@ let
   inherit (eval) config;
   inherit (config) features;
   enable = lib.mapAttrs (n: v: v.enable) features;
-
-  withLib =
-    with enable;
-      avcodec
-      || avdevice
-      || avfilter
-      || avformat
-      || avutil
-      || postproc
-      || swresample
-      || swscale;
-  withBin = with enable; ffmpeg || ffplay || ffprobe || qt-faststart;
-  # Whether a "doc" output will be produced. Note that manpages does not produce
-  # a "doc" output because its files go to "man".
-  withDoc = with enable; doc && (htmlpages || podpages || txtpages);
 in
 
 assert builtins.hasAttr ffmpegVariant variants;
@@ -1018,14 +1026,14 @@ stdenv.mkDerivation (finalAttrs: {
     "--pkg-config=${buildPackages.pkg-config.targetPrefix}pkg-config"
 
     "--datadir=${placeholder "data"}/share/ffmpeg"
-  ] ++ optionals withBin [
+  ] ++ optionals enable.bin-output [
     "--bindir=${placeholder "bin"}/bin"
-  ] ++ optionals withLib [
+  ] ++ optionals enable.lib-output [
     "--libdir=${placeholder "lib"}/lib"
     "--incdir=${placeholder "dev"}/include"
   ] ++ optionals enable.manpages [
     "--mandir=${placeholder "man"}/share/man"
-  ] ++ optionals withDoc [
+  ] ++ optionals enable.doc-output [
     "--docdir=${placeholder "doc"}/share/doc/ffmpeg"
   ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "--cross-prefix=${stdenv.cc.targetPrefix}"
@@ -1084,9 +1092,9 @@ stdenv.mkDerivation (finalAttrs: {
     ${ldLibraryPathEnv}="${lib.concatStringsSep ":" libsToLink}" make check -j$NIX_BUILD_CORES
   '';
 
-  outputs = optionals withBin [ "bin" ] # The first output is the one that gets symlinked by default!
-    ++ optionals withLib [ "lib" "dev" ]
-    ++ optionals withDoc [ "doc" ]
+  outputs = optionals enable.bin-output [ "bin" ] # The first output is the one that gets symlinked by default!
+    ++ optionals enable.lib-output [ "lib" "dev" ]
+    ++ optionals enable.doc-output [ "doc" ]
     ++ optionals enable.manpages [ "man" ]
     ++ [ "data" "out" ] # We need an "out" output because we get an error otherwise. It's just an empty dir.
   ;
@@ -1097,7 +1105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Set RUNPATH so that libnvcuvid and libcuda in /run/opengl-driver(-32)/lib can be found.
   # See the explanation in addOpenGLRunpath.
-  postFixup = optionalString (stdenv.isLinux && withLib) ''
+  postFixup = optionalString (stdenv.isLinux && enable.lib-output) ''
     addOpenGLRunpath ${placeholder "lib"}/lib/libavcodec.so
     addOpenGLRunpath ${placeholder "lib"}/lib/libavutil.so
   ''
