From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6Packages.qtmultimedia: drop upstreamed patch
Date: Thu, 12 Jun 2025 05:42:47 +0000
Message-ID: <416049.patch.33d7e459f5a9@nixpkgs.nixlore.dev>
In-Reply-To: <416049@nixpkgs.nixlore.dev>
References: <416049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416049/commits/33d7e459f5a9842f03730910eae1a0c233f3453f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed818ad52af5c4b8b674fd4883f002cf82189d87)
---
 .../libraries/qt-6/modules/qtmultimedia/default.nix  | 12 ++++--------
 .../fix-qtgui-include-incorrect-case.patch           | 11 -----------
 2 files changed, 4 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index e9ba5ff9c570..e053ca90336c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -62,14 +62,10 @@ qtModule {
       gst-vaapi
     ];
 
-  patches =
-    [
-      ./fix-qtgui-include-incorrect-case.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./windows-no-uppercase-libs.patch
-      ./windows-resolve-function-name.patch
-    ];
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    ./windows-no-uppercase-libs.patch
+    ./windows-resolve-function-name.patch
+  ];
 
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch
deleted file mode 100644
index c67fde93498b..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-+++ b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-@@ -7,7 +7,7 @@
- #include <private/qmultimediautils_p.h>
- #include <private/qwindowsmultimediautils_p.h>
- #include <private/qvideoframe_p.h>
--#include <qtgui/qscreen_platform.h>
-+#include <QtGui/qscreen_platform.h>
- #include "qvideoframe.h"
- 
- #include <qloggingcategory.h>
