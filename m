From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins: support aarch64-darwin
Date: Sat, 05 Dec 2026 16:07:09 +0000
Message-ID: <597992.patch.7447b61fbc2b@nixpkgs.nixlore.dev>
In-Reply-To: <597992@nixpkgs.nixlore.dev>
References: <597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597992/commits/7447b61fbc2b367f37131dec854af763f066e602
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../plugins/obs-3d-effect/package.nix           |  2 +-
 .../plugins/obs-advanced-masks/package.nix      |  2 +-
 .../plugins/obs-aitum-multistream/package.nix   |  2 +-
 .../plugins/obs-aitum-stream-suite/package.nix  |  2 +-
 .../plugins/obs-backgroundremoval/package.nix   | 17 ++++++++++++++++-
 .../plugins/obs-bilibili-stream/package.nix     |  2 +-
 .../plugins/obs-browser-transition/package.nix  |  8 ++++++--
 .../plugins/obs-color-monitor/package.nix       |  2 +-
 .../plugins/obs-composite-blur/package.nix      |  2 +-
 .../plugins/obs-dir-watch-media/package.nix     |  7 ++++++-
 .../plugins/obs-dvd-screensaver/package.nix     |  2 +-
 .../plugins/obs-freeze-filter/package.nix       |  4 ++--
 .../plugins/obs-gradient-source/package.nix     |  2 +-
 .../obs-studio/plugins/obs-hyperion/package.nix |  2 +-
 .../obs-studio/plugins/obs-markdown/package.nix |  2 +-
 .../plugins/obs-media-controls/package.nix      |  2 +-
 .../plugins/obs-move-transition/package.nix     |  2 +-
 .../plugins/obs-multi-rtmp/package.nix          |  2 +-
 .../plugins/obs-mute-filter/package.nix         |  2 +-
 .../obs-studio/plugins/obs-noise/package.nix    |  2 +-
 .../plugins/obs-plugin-countdown/package.nix    |  2 +-
 .../plugins/obs-recursion-effect/package.nix    |  7 ++++++-
 .../plugins/obs-replay-source/package.nix       |  2 +-
 .../plugins/obs-retro-effects/package.nix       |  2 +-
 .../plugins/obs-rgb-levels/package.nix          |  2 +-
 .../plugins/obs-scale-to-sound/package.nix      |  2 +-
 .../plugins/obs-scene-as-transition/package.nix |  2 +-
 .../plugins/obs-shaderfilter/package.nix        |  7 +++++--
 .../plugins/obs-source-clone/package.nix        |  2 +-
 .../plugins/obs-source-record/package.nix       |  2 +-
 .../plugins/obs-source-switcher/package.nix     |  2 +-
 .../plugins/obs-stroke-glow-shadow/package.nix  |  2 +-
 .../plugins/obs-text-pthread/package.nix        |  2 +-
 .../plugins/obs-transition-table/package.nix    |  2 +-
 .../plugins/obs-vertical-canvas/package.nix     |  2 +-
 .../plugins/obs-vintage-filter/package.nix      |  7 ++++++-
 .../obs-studio/plugins/pixel-art/package.nix    |  2 +-
 37 files changed, 77 insertions(+), 40 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
index c9d605ac4e42..d8f66d60c5b5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
index 34d114ccf7aa..3eeef0c7d142 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     mainProgram = "obs-advanced-masks";
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
index 700a762ae7cc..2a01b1e0aa4d 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
index bcf3b323eb80..35bbef983e11 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Aitum/obs-aitum-stream-suite";
     maintainers = with lib.maintainers; [ mistyttm ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index 4c902d06a9d3..93535c137760 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -48,8 +48,23 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
     (lib.cmakeBool "ENABLE_FRONTEND_API" false)
     (lib.cmakeBool "ENABLE_QT" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # clang-scan-deps does not find libc++'s headers.
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
   ];
 
+  # On macOS, the plugin installs itself as in a home directory.
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/lib/obs-plugins
+        mv "$out/Library/Application Support/obs-studio/plugins/obs-backgroundremoval.plugin" $out/lib/obs-plugins/
+        rm -r $out/Library
+      ''
+    else
+      null;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -61,6 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
index c7e48f3a6dc6..0bc62e19d8a8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
     changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
     maintainers = with lib.maintainers; [
       kitsunori
       mistyttm
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
index ae5c25850976..ffbfffcdde84 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
@@ -25,7 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   # obs_source_set_monitoring_type is deprecated since OBS 33
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-Wno-error=deprecated-declarations" ]
+    # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+    ++ lib.optional stdenv.cc.isClang "-Wno-error=unused-command-line-argument"
+  );
 
   cmakeFlags = [
     (lib.cmakeBool "LINUX_PORTABLE" false)
@@ -41,6 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
index 2918e10be3bf..d91ebf004041 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       hlad
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
index 806c9697ab04..f7dae4de98c4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       GaetanLepage
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
index a4694537da26..79fac9dc017c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   cmakeFlags = [
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
@@ -38,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
index 41e3e52ab5be..477de706e4f5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
index 3dec6dbac1dc..f554c23a74e2 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rm -rf "$out/share"
     mkdir -p "$out/share/obs"
     mv "$out/data/obs-plugins" "$out/share/obs"
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       pschmitt
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
index 8175abb298fb..88c109a96ec6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
index a76978103b7a..bc4bc2110d38 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       algram
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
index 94a24e6ba40d..c7f51a1acdf5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
index 4fb55c432d41..946967a1c1a6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
index aff4afa699c3..349206ac1143 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
index 46b9d4e025a8..7dc9ded73eef 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
       jk
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
index 9e6c2ad0c9e8..0a50f4ba278e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
index 0ce39d69da28..8b4cb7c2d25f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
index 610f277b1554..b24993ca3591 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
       GaetanLepage
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
index 8a7c64d491f9..e56c4d81e22b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   cmakeFlags = [
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
@@ -47,6 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
index daf052a41cc9..7dd91176f026 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
       pschmitt
       mistyttm
     ];
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
index a2ac84866ef5..fad4f15cae5a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
index 20fda434b739..2ac087a39841 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
index 98bce30db102..16911b912da4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
index b0976151a8e6..ec3bc7b94425 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
index aaa45cdbf201..e86d2b6120b9 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
@@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString [
+    (if stdenv.cc.isClang then "-Wno-error=unused-function" else "-Wno-error=discarded-qualifiers")
+    "-Wno-error=deprecated-declarations"
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
@@ -47,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
index 0c48d8e9cbaa..a4d68965635e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
index 2c5edd523c59..0900aec23aa1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
index 91875ca8ca50..f9cde23862b7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
index e97368ce1579..edcb1a26270b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
index d3c508d7aa93..243c77888649 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
index 0c2265d65345..86f6f789a754 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
index 0dd74e9f8009..295c663826a4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
index 6b572b3fd125..896b341f2a50 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  # OBS's old plugin helpers give clang -stdlib=libc++ for C too, with -Werror.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   cmakeFlags = [
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
@@ -38,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix b/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
index 0dfef7478f8f..970dd4317317 100644
--- a/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
