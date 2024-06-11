From: "Zach Mitchell" <zmitchell@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: 5.0.1 -> 6.0.0
Date: Tue, 11 Jun 2024 01:36:24 +0000
Message-ID: <318940.patch.87479d66ffc7@nixpkgs.nixlore.dev>
In-Reply-To: <318940@nixpkgs.nixlore.dev>
References: <318940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318940/commits/87479d66ffc78dc6777c16f2b6095a242c35788e
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md    |  1 +
 .../applications/misc/moonlight-qt/darwin.diff | 18 ++++++++++--------
 .../applications/misc/moonlight-qt/default.nix |  6 +++---
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index e645c06f109a..cf713d250b1f 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -5,6 +5,7 @@
 ## Highlights {#sec-release-24.11-highlights}
 
 - Create the first release note entry in this section!
+- The `moonlight-qt` package ([Moonlight game streaming](https://moonlight-stream.org/)) now has HDR support on Linux systems.
 
 ## New Services {#sec-release-24.11-new-services}
 
diff --git a/pkgs/applications/misc/moonlight-qt/darwin.diff b/pkgs/applications/misc/moonlight-qt/darwin.diff
index 0c137fa0774c..280c707921de 100644
--- a/pkgs/applications/misc/moonlight-qt/darwin.diff
+++ b/pkgs/applications/misc/moonlight-qt/darwin.diff
@@ -1,8 +1,10 @@
---- a/app/app.pro	2023-06-24 19:10:00.653377668 +0800
-+++ b/app/app.pro	2023-06-24 19:20:06.632188299 +0800
-@@ -49,19 +49,8 @@
-     INCLUDEPATH += $$PWD/../libs/windows/include
-     LIBS += ws2_32.lib winmm.lib dxva2.lib ole32.lib gdi32.lib user32.lib d3d9.lib dwmapi.lib dbghelp.lib
+diff --git a/app/app.pro b/app/app.pro
+index f8201b53..538cf9b2 100644
+--- a/app/app.pro
++++ b/app/app.pro
+@@ -52,19 +52,8 @@ win32 {
+     # Work around a conflict with math.h inclusion between SDL and Qt 6
+     DEFINES += _USE_MATH_DEFINES
  }
 -macx {
 -    INCLUDEPATH += $$PWD/../libs/mac/include
@@ -21,12 +23,12 @@
      CONFIG += link_pkgconfig
      PKGCONFIG += openssl sdl2 SDL2_ttf opus
  
-@@ -120,13 +109,12 @@
+@@ -152,13 +141,12 @@ win32:!winrt {
      CONFIG += soundio discord-rpc
  }
  macx {
--    LIBS += -lssl -lcrypto -lavcodec.60 -lavutil.58 -lopus -framework SDL2 -framework SDL2_ttf
-     LIBS += -lobjc -framework VideoToolbox -framework AVFoundation -framework CoreVideo -framework CoreGraphics -framework CoreMedia -framework AppKit -framework Metal
+-    LIBS += -lssl -lcrypto -lavcodec.61 -lavutil.59 -lopus -framework SDL2 -framework SDL2_ttf
+     LIBS += -lobjc -framework VideoToolbox -framework AVFoundation -framework CoreVideo -framework CoreGraphics -framework CoreMedia -framework AppKit -framework Metal -framework QuartzCore
  
      # For libsoundio
      LIBS += -framework CoreAudio -framework AudioUnit
diff --git a/pkgs/applications/misc/moonlight-qt/default.nix b/pkgs/applications/misc/moonlight-qt/default.nix
index 59c0b6eb8fba..f641c2168595 100644
--- a/pkgs/applications/misc/moonlight-qt/default.nix
+++ b/pkgs/applications/misc/moonlight-qt/default.nix
@@ -25,13 +25,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "moonlight-qt";
-  version = "5.0.1";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "moonlight-stream";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-0ONjUqpM1tUnyaEnMgVl7ff6pND7kyqouv2mpgteZP0=";
+    sha256 = "sha256-tXlcHQhXnGdZqUlOHPN1f4vaGlF/kGkTybVW/+FMGX8=";
     fetchSubmodules = true;
   };
 
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     description = "Play your PC games on almost any device";
     homepage = "https://moonlight-stream.org";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ luc65r ];
+    maintainers = with maintainers; [ luc65r zmitchell ];
     platforms = platforms.all;
     mainProgram = "moonlight";
   };
