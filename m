From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] moonlight-qt: Use upstream patches to handle darwin prebuilts
Date: Wed, 03 Jul 2024 13:13:53 +0000
Message-ID: <324337.patch.b88ccb8098cd@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/b88ccb8098cd7bd98878d2c06aa18a53b5837d56
X-GitHub-Login: arielhernandezmusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/moonlight-qt/darwin.diff             | 40 -------------------
 .../misc/moonlight-qt/default.nix             | 18 ++++++++-
 2 files changed, 16 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/misc/moonlight-qt/darwin.diff

diff --git a/pkgs/applications/misc/moonlight-qt/darwin.diff b/pkgs/applications/misc/moonlight-qt/darwin.diff
deleted file mode 100644
index 280c707921de..000000000000
--- a/pkgs/applications/misc/moonlight-qt/darwin.diff
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/app/app.pro b/app/app.pro
-index f8201b53..538cf9b2 100644
---- a/app/app.pro
-+++ b/app/app.pro
-@@ -52,19 +52,8 @@ win32 {
-     # Work around a conflict with math.h inclusion between SDL and Qt 6
-     DEFINES += _USE_MATH_DEFINES
- }
--macx {
--    INCLUDEPATH += $$PWD/../libs/mac/include
--    INCLUDEPATH += $$PWD/../libs/mac/Frameworks/SDL2.framework/Versions/A/Headers
--    INCLUDEPATH += $$PWD/../libs/mac/Frameworks/SDL2_ttf.framework/Versions/A/Headers
--    LIBS += -L$$PWD/../libs/mac/lib -F$$PWD/../libs/mac/Frameworks
--
--    # QMake doesn't handle framework-style includes correctly on its own
--    QMAKE_CFLAGS += -F$$PWD/../libs/mac/Frameworks
--    QMAKE_CXXFLAGS += -F$$PWD/../libs/mac/Frameworks
--    QMAKE_OBJECTIVE_CFLAGS += -F$$PWD/../libs/mac/Frameworks
--}
- 
--unix:!macx {
-+unix {
-     CONFIG += link_pkgconfig
-     PKGCONFIG += openssl sdl2 SDL2_ttf opus
- 
-@@ -152,13 +141,12 @@ win32:!winrt {
-     CONFIG += soundio discord-rpc
- }
- macx {
--    LIBS += -lssl -lcrypto -lavcodec.61 -lavutil.59 -lopus -framework SDL2 -framework SDL2_ttf
-     LIBS += -lobjc -framework VideoToolbox -framework AVFoundation -framework CoreVideo -framework CoreGraphics -framework CoreMedia -framework AppKit -framework Metal -framework QuartzCore
- 
-     # For libsoundio
-     LIBS += -framework CoreAudio -framework AudioUnit
- 
--    CONFIG += ffmpeg soundio discord-rpc
-+    CONFIG += ffmpeg soundio
- }
- 
- SOURCES += \
diff --git a/pkgs/applications/misc/moonlight-qt/default.nix b/pkgs/applications/misc/moonlight-qt/default.nix
index f641c2168595..47a594995609 100644
--- a/pkgs/applications/misc/moonlight-qt/default.nix
+++ b/pkgs/applications/misc/moonlight-qt/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , wrapQtAppsHook
 , pkg-config
 , qmake
@@ -35,7 +36,19 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  patches = [ ./darwin.diff ];
+  patches = [
+    # Add 'CONFIG+=disable-prebuilts' qmake option
+    # When specified, qmake uses pkg-config for libraries on macOS instead of the prebuilts in the libs submodule.
+    (fetchpatch {
+      url = "https://github.com/moonlight-stream/moonlight-qt/commit/83811e2a077b78409cf79ed77b8437041159ad88.patch";
+      hash = "sha256-JlYtUiY0jJMNjF4KWpo58MOGufbl+od+UC+uxmu3ZF4=";
+    })
+    # Don't bundle libs into the final app package if disable-prebuilts is set
+    (fetchpatch {
+      url = "https://github.com/moonlight-stream/moonlight-qt/commit/640ac3f9fe90197c826c9694942b9cd7be53f757.patch";
+      hash = "sha256-l7bpkR9f3+Xwx5e7p9IGddjHrV77BrCHkTQ9cwDyYeY=";
+    })
+  ];
 
   nativeBuildInputs = [
     wrapQtAppsHook
@@ -64,10 +77,11 @@ stdenv.mkDerivation rec {
     VideoToolbox
   ];
 
+  qmakeFlags = [ "CONFIG+=disable-prebuilts" ];
+
   postInstall = lib.optionalString stdenv.isDarwin ''
     mkdir $out/Applications $out/bin
     mv app/Moonlight.app $out/Applications
-    rm -r $out/Applications/Moonlight.app/Contents/Frameworks
     ln -s $out/Applications/Moonlight.app/Contents/MacOS/Moonlight $out/bin/moonlight
   '';
 
