From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/74] qgroundcontrol: trim small patches for v5.1.5, drop five no-longer-needed ones
Date: Fri, 30 May 2025 07:00:00 +0000
Message-ID: <412266.patch.970764eaf2c1@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/970764eaf2c1bd82453a57c00a9db21612ceabff
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has independently fixed several of the small forward-compat gaps
our old patches worked around, so drop them entirely:
- find-qt-location-private.patch: the top-level find_package(Qt6
  COMPONENTS ...) list now includes LocationPrivate.
- missing-unistd-include.patch: getuid() moved into
  Platform::isRunningAsRoot() (src/Utilities/Platform/Platform.cc), which
  already guards its own <unistd.h> include.
- qflags-arg-overload.patch: ADSBVehicle::update() already calls .toInt()
  on the QFlags value before QString::arg().
- qbytearray-char-arg-overload.patch: Bootloader::_burnMulti()'s error
  string already casts the QByteArray-indexed char through quint8/
  qulonglong before QString::arg().
- mavlink-control-status-field-rename.patch: Vehicle::_handleControlStatus()
  already uses controlStatus.gcs_main/_gcsMain throughout, matching the
  pinned mavlink-c-library-v2's CONTROL_STATUS definition.

The remaining four still apply but needed rewriting for new paths/content:
missing-qelapsedtimer-includes.patch (now only 3 of the original 5 files
still need it), no-appimage-in-install.patch (now patches
cmake/install/Install.cmake; the AppImage step itself is now cleanly
conditional on QGC_CREATE_APPIMAGE upstream, so handled via a cmakeFlag
instead), no-git-info-crash.patch (now patches cmake/modules/Git.cmake,
guarding its unconditional QGC_APP_VERSION/_STR set()s so a pre-set cache
variable wins), and libevents-wide-target-system.patch (the callback
implementation moved to src/MAVLink/LibEvents/MAVLinkEventManager.cc).

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../find-qt-location-private.patch            |  12 --
 .../libevents-wide-target-system.patch        |  64 ++++-----
 .../mavlink-control-status-field-rename.patch |  15 ---
 .../missing-qelapsedtimer-includes.patch      |  48 ++-----
 .../missing-unistd-include.patch              |  15 ---
 .../no-appimage-in-install.patch              |  30 ++---
 .../qg/qgroundcontrol/no-git-info-crash.patch | 126 ++++--------------
 .../qbytearray-char-arg-overload.patch        |  13 --
 .../qgroundcontrol/qflags-arg-overload.patch  |  13 --
 9 files changed, 77 insertions(+), 259 deletions(-)
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch b/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
deleted file mode 100644
index 75993d5e7be5..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 1111111..2222222 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -190,6 +190,7 @@
-         Gui
-         LinguistTools
-         Location
-+        LocationPrivate
-         Multimedia
-         Network
-         OpenGL
diff --git a/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch b/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
index 7aeb64dc306f..d89bf5a2b28f 100644
--- a/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
@@ -2,38 +2,40 @@ diff --git a/src/MAVLink/LibEvents/EventHandler.h b/src/MAVLink/LibEvents/EventH
 index 1111111..2222222 100644
 --- a/src/MAVLink/LibEvents/EventHandler.h
 +++ b/src/MAVLink/LibEvents/EventHandler.h
-@@ -21,7 +21,7 @@
- {
+@@ -23,7 +23,7 @@ class EventHandler : public QObject
      Q_OBJECT
+
  public:
--    using send_request_event_message_f = std::function<void(const mavlink_request_event_t& msg)>;
-+    using send_request_event_message_f = std::function<void(const mavlink_request_event_t& msg, uint32_t targetSystemId)>;
+-    using send_request_event_message_f = std::function<void(const mavlink_request_event_t &msg)>;
++    using send_request_event_message_f = std::function<void(const mavlink_request_event_t &msg, uint32_t targetSystemId)>;
      using handle_event_f = std::function<void(std::unique_ptr<events::parser::ParsedEvent>)>;
- 
-     EventHandler(QObject* parent, const QString& profile, handle_event_f handleEventCB,
-diff --git a/src/Vehicle/Vehicle.cc b/src/Vehicle/Vehicle.cc
+
+     EventHandler(QObject *parent,
+diff --git a/src/MAVLink/LibEvents/MAVLinkEventManager.cc b/src/MAVLink/LibEvents/MAVLinkEventManager.cc
 index 1111111..2222222 100644
---- a/src/Vehicle/Vehicle.cc
-+++ b/src/Vehicle/Vehicle.cc
-@@ -1230,15 +1230,18 @@
-     if (eventData == _events.end()) {
-         // add new component
- 
--        auto sendRequestEventMessageCB = [this](const mavlink_request_event_t& msg) {
-+        auto sendRequestEventMessageCB = [this](const mavlink_request_event_t& msg, uint32_t targetSystemId) {
-             SharedLinkInterfacePtr sharedLink = vehicleLinkManager()->primaryLink().lock();
-             if (sharedLink) {
-                 mavlink_message_t message;
--                mavlink_msg_request_event_encode_chan(MAVLinkProtocol::instance()->getSystemId(),
-+                // Use pack_chan (rather than encode_chan, which would just copy the
-+                // already-narrowed/sentineled msg.target_system back out) so a wide
-+                // target_system_id still ends up correctly in the extended header.
-+                mavlink_msg_request_event_pack_chan(MAVLinkProtocol::instance()->getSystemId(),
-                         MAVLinkProtocol::getComponentId(),
-                         sharedLink->mavlinkChannel(),
-                         &message,
--                        &msg);
-+                        targetSystemId, msg.target_component, msg.first_sequence, msg.last_sequence);
-                 sendMessageOnLinkThreadSafe(sharedLink.get(), message);
-             }
-         };
+--- a/src/MAVLink/LibEvents/MAVLinkEventManager.cc
++++ b/src/MAVLink/LibEvents/MAVLinkEventManager.cc
+@@ -85,16 +85,19 @@ EventHandler &MAVLinkEventManager::_eventHandlerForCompId(uint8_t compid)
+     }
+
+     // Send mavlink REQUEST_EVENT on behalf of the protocol state machine.
+-    auto sendRequestEventMessageCB = [this](const mavlink_request_event_t &msg) {
++    auto sendRequestEventMessageCB = [this](const mavlink_request_event_t &msg, uint32_t targetSystemId) {
+         SharedLinkInterfacePtr sharedLink = _vehicle->vehicleLinkManager()->primaryLink().lock();
+         if (!sharedLink) {
+             return;
+         }
+         mavlink_message_t message;
+-        mavlink_msg_request_event_encode_chan(MAVLinkProtocol::instance()->getSystemId(),
++        // Use pack_chan (rather than encode_chan, which would just copy the
++        // already-narrowed/sentineled msg.target_system back out) so a wide
++        // target_system_id still ends up correctly in the extended header.
++        mavlink_msg_request_event_pack_chan(MAVLinkProtocol::instance()->getSystemId(),
+                                               MAVLinkProtocol::getComponentId(),
+                                               sharedLink->mavlinkChannel(),
+                                               &message,
+-                                              &msg);
++                                              targetSystemId, msg.target_component, msg.first_sequence, msg.last_sequence);
+         _vehicle->sendMessageOnLinkThreadSafe(sharedLink.get(), message);
+     };
+
diff --git a/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch b/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
deleted file mode 100644
index c110b2cca1c8..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/Vehicle/Vehicle.cc b/src/Vehicle/Vehicle.cc
-index 1111111..2222222 100644
---- a/src/Vehicle/Vehicle.cc
-+++ b/src/Vehicle/Vehicle.cc
-@@ -4094,8 +4094,8 @@
-         updateControlStatusSignals = true;
-     }
- 
--    if (_sysid_in_control != controlStatus.sysid_in_control) {
--        _sysid_in_control = controlStatus.sysid_in_control;
-+    if (_sysid_in_control != controlStatus.gcs_main) {
-+        _sysid_in_control = controlStatus.gcs_main;
-         updateControlStatusSignals = true;
-     }
- 
diff --git a/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch b/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
index df3d1fdd60bd..63a8195b7eea 100644
--- a/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/missing-qelapsedtimer-includes.patch
@@ -2,58 +2,34 @@ diff --git a/src/Comms/UDPLink.cc b/src/Comms/UDPLink.cc
 index 1111111..2222222 100644
 --- a/src/Comms/UDPLink.cc
 +++ b/src/Comms/UDPLink.cc
-@@ -13,6 +13,7 @@
- #include "QGCLoggingCategory.h"
+@@ -4,6 +4,7 @@
+ #include "QGCNetworkHelper.h"
  #include "SettingsManager.h"
- 
+
 +#include <QtCore/QElapsedTimer>
  #include <QtCore/QMutexLocker>
  #include <QtCore/QThread>
  #include <QtNetwork/QHostInfo>
-diff --git a/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc b/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
-index 1111111..2222222 100644
---- a/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
-+++ b/src/VideoManager/VideoReceiver/GStreamer/GstVideoReceiver.cc
-@@ -22,6 +22,7 @@
- #include "QGCLoggingCategory.h"
- 
- #include <QtCore/QDateTime>
-+#include <QtCore/QElapsedTimer>
- #include <QtCore/QUrl>
- #include <QtQuick/QQuickItem>
- 
 diff --git a/src/Joystick/Joystick.h b/src/Joystick/Joystick.h
 index 1111111..2222222 100644
 --- a/src/Joystick/Joystick.h
 +++ b/src/Joystick/Joystick.h
-@@ -11,6 +11,7 @@
- 
- #include "MAVLinkLib.h"
- 
+@@ -2,6 +2,7 @@
+
+ #include "QGCMAVLink.h"
+
 +#include <QtCore/QElapsedTimer>
- #include <QtCore/QLoggingCategory>
  #include <QtCore/QObject>
  #include <QtCore/QThread>
-diff --git a/src/QtLocationPlugin/QGCTileCacheWorker.h b/src/QtLocationPlugin/QGCTileCacheWorker.h
-index 1111111..2222222 100644
---- a/src/QtLocationPlugin/QGCTileCacheWorker.h
-+++ b/src/QtLocationPlugin/QGCTileCacheWorker.h
-@@ -18,6 +18,7 @@
- 
- #pragma once
- 
-+#include <QtCore/QElapsedTimer>
- #include <QtCore/QLoggingCategory>
- #include <QtCore/QMutex>
- #include <QtCore/QQueue>
+ #include <QtCore/QVariantMap>
 diff --git a/src/Vehicle/Actuators/ActuatorTesting.h b/src/Vehicle/Actuators/ActuatorTesting.h
 index 1111111..2222222 100644
 --- a/src/Vehicle/Actuators/ActuatorTesting.h
 +++ b/src/Vehicle/Actuators/ActuatorTesting.h
-@@ -13,6 +13,7 @@
- #include "QmlObjectListModel.h"
- #include "Vehicle.h"
- #include "MAVLinkLib.h"
+@@ -7,6 +7,7 @@
+ #include "MAVLinkEnums.h"
+ #include "QGCMAVLinkTypes.h"
+
 +#include <QtCore/QElapsedTimer>
  #include <QtCore/QObject>
  #include <QtCore/QString>
diff --git a/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch b/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch
deleted file mode 100644
index f13c2f9f4450..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/missing-unistd-include.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/main.cc b/src/main.cc
-index 1111111..2222222 100644
---- a/src/main.cc
-+++ b/src/main.cc
-@@ -14,6 +14,10 @@
-     #include <QtCore/QProcessEnvironment>
- #endif
- 
-+#ifdef Q_OS_LINUX
-+    #include <unistd.h>
-+#endif
-+
- #include "QGCApplication.h"
- #include "QGCLogging.h"
- #include "CmdLineOptParser.h"
diff --git a/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch b/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch
index a44682b9b0e0..423af3182d63 100644
--- a/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch
@@ -1,27 +1,15 @@
-diff --git a/cmake/Install.cmake b/cmake/Install.cmake
+diff --git a/cmake/install/Install.cmake b/cmake/install/Install.cmake
 index 1111111..2222222 100644
---- a/cmake/Install.cmake
-+++ b/cmake/Install.cmake
-@@ -31,7 +31,9 @@
-     NO_UNSUPPORTED_PLATFORM_ERROR
-     DEPLOY_USER_QML_MODULES_ON_UNSUPPORTED_PLATFORM
+--- a/cmake/install/Install.cmake
++++ b/cmake/install/Install.cmake
+@@ -64,7 +64,9 @@ qt_generate_deploy_qml_app_script(
+     ${deploy_exclude_plugins}
  )
+
 -install(SCRIPT ${deploy_script})
 +if(NOT LINUX)
 +    install(SCRIPT ${deploy_script})
 +endif()
- 
- if(ANDROID)
-     # get_target_property(QGC_ANDROID_DEPLOY_FILE ${CMAKE_PROJECT_NAME} QT_ANDROID_DEPLOYMENT_SETTINGS_FILE)
-@@ -60,11 +62,6 @@
-         FILES ${CMAKE_BINARY_DIR}/metainfo/org.mavlink.qgroundcontrol.metainfo.xml
-         DESTINATION ${CMAKE_INSTALL_DATADIR}/metainfo/
-     )
--    install(
--        FILES ${CMAKE_SOURCE_DIR}/deploy/linux/AppRun
--        DESTINATION ${CMAKE_BINARY_DIR}
--    )
--    install(SCRIPT "${CMAKE_SOURCE_DIR}/cmake/CreateAppImage.cmake")
- elseif(WIN32)
-     install(CODE "set(CMAKE_PROJECT_NAME ${CMAKE_PROJECT_NAME})")
-     install(CODE "set(QGC_ORG_NAME ${QGC_ORG_NAME})")
+ message(STATUS "QGC: Qt deployment script: ${deploy_script}")
+
+ # Strip unused SQL-driver/TIFF plugins whose missing backing libs would abort
diff --git a/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch b/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch
index 5021349f7de4..6d810abf7440 100644
--- a/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch
@@ -1,104 +1,24 @@
-diff --git a/cmake/Git.cmake b/cmake/Git.cmake
+diff --git a/cmake/modules/Git.cmake b/cmake/modules/Git.cmake
 index 1111111..2222222 100644
---- a/cmake/Git.cmake
-+++ b/cmake/Git.cmake
-@@ -21,50 +21,66 @@
- 
- include(CMakePrintHelpers)
- 
--execute_process(
--    COMMAND ${GIT_EXECUTABLE} rev-parse --abbrev-ref @
--    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
--    OUTPUT_VARIABLE QGC_GIT_BRANCH
--    OUTPUT_STRIP_TRAILING_WHITESPACE
--)
-+# Building from a source tarball/export rather than a git checkout (no
-+# .git directory) is a normal case upstream didn't handle: every git
-+# command below would otherwise fail silently (empty OUTPUT_VARIABLE),
-+# which then crashes the string(FIND) call just below. Guard each lookup,
-+# and let any of these be pre-set (e.g. by a packager that already knows
-+# the version) via a cache variable instead.
-+if(NOT DEFINED QGC_GIT_BRANCH AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
-+    execute_process(
-+        COMMAND ${GIT_EXECUTABLE} rev-parse --abbrev-ref @
-+        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
-+        OUTPUT_VARIABLE QGC_GIT_BRANCH
-+        OUTPUT_STRIP_TRAILING_WHITESPACE
-+    )
-+endif()
- # cmake_print_variables(QGC_GIT_BRANCH)
- 
--execute_process(
--    COMMAND ${GIT_EXECUTABLE} rev-parse --short @
--    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
--    OUTPUT_VARIABLE QGC_GIT_HASH
--    OUTPUT_STRIP_TRAILING_WHITESPACE
--)
-+if(NOT DEFINED QGC_GIT_HASH AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
-+    execute_process(
-+        COMMAND ${GIT_EXECUTABLE} rev-parse --short @
-+        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
-+        OUTPUT_VARIABLE QGC_GIT_HASH
-+        OUTPUT_STRIP_TRAILING_WHITESPACE
-+    )
-+endif()
- # cmake_print_variables(QGC_GIT_HASH)
- 
--execute_process(
--    COMMAND ${GIT_EXECUTABLE} describe --always --tags
--    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
--    OUTPUT_VARIABLE QGC_APP_VERSION_STR
--    OUTPUT_STRIP_TRAILING_WHITESPACE
--)
-+if(NOT DEFINED QGC_APP_VERSION_STR AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
-+    execute_process(
-+        COMMAND ${GIT_EXECUTABLE} describe --always --tags
-+        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
-+        OUTPUT_VARIABLE QGC_APP_VERSION_STR
-+        OUTPUT_STRIP_TRAILING_WHITESPACE
-+    )
-+endif()
- # cmake_print_variables(QGC_APP_VERSION_STR)
- 
--execute_process(
--    COMMAND ${GIT_EXECUTABLE} describe --always --abbrev=0
--    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
--    OUTPUT_VARIABLE QGC_APP_VERSION
--    OUTPUT_STRIP_TRAILING_WHITESPACE
--)
-+if(NOT DEFINED QGC_APP_VERSION AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
-+    execute_process(
-+        COMMAND ${GIT_EXECUTABLE} describe --always --abbrev=0
-+        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
-+        OUTPUT_VARIABLE QGC_APP_VERSION
-+        OUTPUT_STRIP_TRAILING_WHITESPACE
-+    )
-+endif()
- # cmake_print_variables(QGC_APP_VERSION)
- 
--execute_process(
--    COMMAND ${GIT_EXECUTABLE} log -1 --format=%aI ${QGC_APP_VERSION}
--    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
--    OUTPUT_VARIABLE QGC_APP_DATE
--    OUTPUT_STRIP_TRAILING_WHITESPACE
--)
-+if(NOT DEFINED QGC_APP_DATE AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
-+    execute_process(
-+        COMMAND ${GIT_EXECUTABLE} log -1 --format=%aI ${QGC_APP_VERSION}
-+        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
-+        OUTPUT_VARIABLE QGC_APP_DATE
-+        OUTPUT_STRIP_TRAILING_WHITESPACE
-+    )
-+endif()
- # cmake_print_variables(QGC_APP_DATE)
- 
--string(FIND ${QGC_APP_VERSION} "v" QGC_APP_VERSION_VALID)
-+string(FIND "${QGC_APP_VERSION}" "v" QGC_APP_VERSION_VALID)
- if(QGC_APP_VERSION_VALID GREATER -1)
--    string(REPLACE "v" "" QGC_APP_VERSION ${QGC_APP_VERSION})
--else()
-+    string(REPLACE "v" "" QGC_APP_VERSION "${QGC_APP_VERSION}")
-+elseif(NOT QGC_APP_VERSION)
-     set(QGC_APP_VERSION "0.0.0")
- endif()
- string(REGEX MATCH "([0-9]+)\\.([0-9]+)\\.([0-9]+)" QGC_APP_VERSION_MATCH ${QGC_APP_VERSION})
+--- a/cmake/modules/Git.cmake
++++ b/cmake/modules/Git.cmake
+@@ -12,8 +12,17 @@
+     set(QGC_GIT_BRANCH "unknown")
+     set(QGC_GIT_HASH "0000000")
+     set(QGC_GIT_DIRTY FALSE)
+-    set(QGC_APP_VERSION_STR "v0.0.0")
+-    set(QGC_APP_VERSION "0.0.0")
++    # Let a packager-provided cache variable (e.g. our QGC_APP_VERSION/
++    # QGC_APP_VERSION_STR cmakeFlags) win over this fallback instead of being
++    # silently shadowed by it: a plain set() here would otherwise shadow the
++    # cache value with "0.0.0" for the rest of configure, since this file is
++    # include()d into the top-level scope.
++    if(NOT DEFINED QGC_APP_VERSION_STR)
++        set(QGC_APP_VERSION_STR "v0.0.0")
++    endif()
++    if(NOT DEFINED QGC_APP_VERSION)
++        set(QGC_APP_VERSION "0.0.0")
++    endif()
+     set(QGC_APP_VERSION_MAJOR "0")
+     set(QGC_APP_VERSION_MINOR "0")
+     set(QGC_APP_VERSION_PATCH "0")
diff --git a/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch b/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
deleted file mode 100644
index d875e87a762d..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/Vehicle/VehicleSetup/Bootloader.cc b/src/Vehicle/VehicleSetup/Bootloader.cc
-index 1111111..2222222 100644
---- a/src/Vehicle/VehicleSetup/Bootloader.cc
-+++ b/src/Vehicle/VehicleSetup/Bootloader.cc
-@@ -651,7 +651,7 @@
-             
-             for (int i=0; i<bytesToRead; i++) {
-                 if ((uint8_t)imageBytes[bytesIndex + i] != readBuf[i]) {
--                    _errorString = tr("Compare failed: expected(0x%1) actual(0x%2) at address: 0x%3").arg(imageBytes[bytesIndex + i], 2, 16, QLatin1Char('0')).arg(readBuf[i], 2, 16, QLatin1Char('0')).arg(readAddress + i, 8, 16, QLatin1Char('0'));
-+                    _errorString = tr("Compare failed: expected(0x%1) actual(0x%2) at address: 0x%3").arg((uint8_t)imageBytes[bytesIndex + i], 2, 16, QLatin1Char('0')).arg(readBuf[i], 2, 16, QLatin1Char('0')).arg(readAddress + i, 8, 16, QLatin1Char('0'));
-                     return false;
-                 }
-             }
diff --git a/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch b/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch
deleted file mode 100644
index 02de81f8bed0..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/ADSB/ADSBVehicle.cc b/src/ADSB/ADSBVehicle.cc
-index 1111111..2222222 100644
---- a/src/ADSB/ADSBVehicle.cc
-+++ b/src/ADSB/ADSBVehicle.cc
-@@ -36,7 +36,7 @@
-         return;
-     }
- 
--    qCDebug(ADSBVehicleLog) << "Updating" << QStringLiteral("%1 Flags: %2").arg(vehicleInfo.icaoAddress, 0, 16).arg(vehicleInfo.availableFlags, 0, 2);
-+    qCDebug(ADSBVehicleLog) << "Updating" << QStringLiteral("%1 Flags: %2").arg(vehicleInfo.icaoAddress, 0, 16).arg(vehicleInfo.availableFlags.toInt(), 0, 2);
- 
-     if (vehicleInfo.availableFlags & ADSB::LocationAvailable) {
-         if (!QGC::fuzzyCompare(vehicleInfo.location.latitude(), coordinate().latitude()) || !QGC::fuzzyCompare(vehicleInfo.location.longitude(), coordinate().longitude())) {
