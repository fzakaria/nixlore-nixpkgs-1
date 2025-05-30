From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/74] qgroundcontrol: fix missing includes
Date: Fri, 30 May 2025 06:59:42 +0000
Message-ID: <412266.patch.7b41440ace33@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/7b41440ace33df1f083c0b4ba7c48c5b255fce52
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 files use QElapsedTimer, and main.cc uses the POSIX getuid(), without
including the headers that declare them. Both happen to compile on
whatever toolchain/Qt version upstream's CI uses because the
declarations come in transitively through some other header there,
but that's not reliable - real upstream bugs, not Nix-specific.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../missing-qelapsedtimer-includes.patch      | 60 +++++++++++++++++++
 .../missing-unistd-include.patch              | 15 +++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  9 +++
 3 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch b/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
new file mode 100644
index 000000000000..df3d1fdd60bd
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
@@ -0,0 +1,60 @@
+diff --git a/src/Comms/UDPLink.cc b/src/Comms/UDPLink.cc
+index 1111111..2222222 100644
+--- a/src/Comms/UDPLink.cc
++++ b/src/Comms/UDPLink.cc
+@@ -13,6 +13,7 @@
+ #include "QGCLoggingCategory.h"
+ #include "SettingsManager.h"
+ 
++#include <QtCore/QElapsedTimer>
+ #include <QtCore/QMutexLocker>
+ #include <QtCore/QThread>
+ #include <QtNetwork/QHostInfo>
+diff --git a/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc b/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
+index 1111111..2222222 100644
+--- a/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
++++ b/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
+@@ -22,6 +22,7 @@
+ #include "QGCLoggingCategory.h"
+ 
+ #include <QtCore/QDateTime>
++#include <QtCore/QElapsedTimer>
+ #include <QtCore/QUrl>
+ #include <QtQuick/QQuickItem>
+ 
+diff --git a/src/Joystick/Joystick.h b/src/Joystick/Joystick.h
+index 1111111..2222222 100644
+--- a/src/Joystick/Joystick.h
++++ b/src/Joystick/Joystick.h
+@@ -11,6 +11,7 @@
+ 
+ #include "MAVLinkLib.h"
+ 
++#include <QtCore/QElapsedTimer>
+ #include <QtCore/QLoggingCategory>
+ #include <QtCore/QObject>
+ #include <QtCore/QThread>
+diff --git a/src/QtLocationPlugin/QGCTileCacheWorker.h b/src/QtLocationPlugin/QGCTileCacheWorker.h
+index 1111111..2222222 100644
+--- a/src/QtLocationPlugin/QGCTileCacheWorker.h
++++ b/src/QtLocationPlugin/QGCTileCacheWorker.h
+@@ -18,6 +18,7 @@
+ 
+ #pragma once
+ 
++#include <QtCore/QElapsedTimer>
+ #include <QtCore/QLoggingCategory>
+ #include <QtCore/QMutex>
+ #include <QtCore/QQueue>
+diff --git a/src/Vehicle/Actuators/ActuatorTesting.h b/src/Vehicle/Actuators/ActuatorTesting.h
+index 1111111..2222222 100644
+--- a/src/Vehicle/Actuators/ActuatorTesting.h
++++ b/src/Vehicle/Actuators/ActuatorTesting.h
+@@ -13,6 +13,7 @@
+ #include "QmlObjectListModel.h"
+ #include "Vehicle.h"
+ #include "MAVLinkLib.h"
++#include <QtCore/QElapsedTimer>
+ #include <QtCore/QObject>
+ #include <QtCore/QString>
+ #include <QtCore/QTimer>
diff --git a/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch b/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch
new file mode 100644
index 000000000000..f13c2f9f4450
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch
@@ -0,0 +1,15 @@
+diff --git a/src/main.cc b/src/main.cc
+index 1111111..2222222 100644
+--- a/src/main.cc
++++ b/src/main.cc
+@@ -14,6 +14,10 @@
+     #include <QtCore/QProcessEnvironment>
+ #endif
+ 
++#ifdef Q_OS_LINUX
++    #include <unistd.h>
++#endif
++
+ #include "QGCApplication.h"
+ #include "QGCLogging.h"
+ #include "CmdLineOptParser.h"
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 46d834d1218b..271db5c08ad3 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -72,6 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     # Nix-specific issue - CMake's package resolution doesn't pull in
     # private modules as a side effect of requesting the public one.
     ./find-qt-location-private.patch
+    # 5 files use QElapsedTimer without including it directly (it happens to
+    # come in transitively through some other Qt header on the Qt version
+    # upstream's CI uses, but not reliably - a real upstream bug, not
+    # Nix-specific). TODO: Upstream.
+    ./missing-qelapsedtimer-includes.patch
+    # getuid() is POSIX, declared in unistd.h, which main.cc never includes
+    # (another case of relying on transitive inclusion that doesn't hold
+    # here). TODO: Upstream.
+    ./missing-unistd-include.patch
   ];
 
   # Never let a vendored copy of a dependency's sources (checked into QGC's
