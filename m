From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/74] qgroundcontrol: fix two newly-surfaced upstream CMake/compiler bugs
Date: Fri, 30 May 2025 07:00:03 +0000
Message-ID: <412266.patch.094f02efc466@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/094f02efc4663df102eef6a6baa8b95d37bc8d73
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qgc_disable_dependency_warnings() (cmake/CompilerWarnings.cmake) already
special-cases INTERFACE_LIBRARY targets but never checks for IMPORTED
ones; calling target_compile_options() with a PRIVATE/PUBLIC scope on an
IMPORTED target (e.g. our real ulog_cpp::ulog_cpp, found via
find_package instead of being CPM-built) is a hard CMake error - only
INTERFACE properties are settable on IMPORTED targets. Fix it the same
way the existing INTERFACE_LIBRARY case is handled: return early
(IMPORTED targets are prebuilt, so there's nothing left to disable
warnings on anyway).

Three call sites (APMSensorsComponentController.cc, QGCCameraManager.cc,
FTPManager.cc) compare mavlink_message_t's sysid (uint32_t) directly
against Vehicle::id() (int) with -Werror=sign-compare active. Cast to
match types instead of touching the comparison semantics.

Both are genuine upstream bugs independent of our packaging - not every
compiler/flag combination upstream tests against flags them.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 ...ix-disable-warnings-imported-targets.patch | 21 ++++++++++
 .../fix-sysid-vehicle-id-sign-compare.patch   | 39 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-disable-warnings-imported-targets.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-sysid-vehicle-id-sign-compare.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-disable-warnings-imported-targets.patch b/pkgs/by-name/qg/qgroundcontrol/fix-disable-warnings-imported-targets.patch
new file mode 100644
index 000000000000..9ae903e0c75c
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-disable-warnings-imported-targets.patch
@@ -0,0 +1,21 @@
+diff --git a/cmake/CompilerWarnings.cmake b/cmake/CompilerWarnings.cmake
+index 1111111..2222222 100644
+--- a/cmake/CompilerWarnings.cmake
++++ b/cmake/CompilerWarnings.cmake
+@@ -119,6 +119,16 @@ function(qgc_disable_dependency_warnings target)
+         return()
+     endif()
+
++    get_target_property(_is_imported ${target} IMPORTED)
++    if(_is_imported)
++        # target_compile_options() only allows setting INTERFACE properties on
++        # IMPORTED targets - they're already built, so there are no compile
++        # flags left to change. CMake also already treats an IMPORTED
++        # target's own INTERFACE_INCLUDE_DIRECTORIES as SYSTEM for any
++        # consumer by default, so there's nothing left to do here either.
++        return()
++    endif()
++
+     set(_scope PRIVATE)
+
+     set_target_properties(${target} PROPERTIES SYSTEM TRUE)
diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-sysid-vehicle-id-sign-compare.patch b/pkgs/by-name/qg/qgroundcontrol/fix-sysid-vehicle-id-sign-compare.patch
new file mode 100644
index 000000000000..96a833723916
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-sysid-vehicle-id-sign-compare.patch
@@ -0,0 +1,39 @@
+diff --git a/src/AutoPilotPlugins/APM/APMSensorsComponentController.cc b/src/AutoPilotPlugins/APM/APMSensorsComponentController.cc
+index ee4bf14..16211c2 100644
+--- a/src/AutoPilotPlugins/APM/APMSensorsComponentController.cc
++++ b/src/AutoPilotPlugins/APM/APMSensorsComponentController.cc
+@@ -682,7 +682,7 @@ void APMSensorsComponentController::_mavlinkMessageReceived(LinkInterface *link,
+ {
+     Q_UNUSED(link);
+ 
+-    if (message.sysid != _vehicle->id()) {
++    if (message.sysid != static_cast<uint32_t>(_vehicle->id())) {
+         return;
+     }
+ 
+diff --git a/src/Camera/QGCCameraManager.cc b/src/Camera/QGCCameraManager.cc
+index a79c500..0c4b1e8 100644
+--- a/src/Camera/QGCCameraManager.cc
++++ b/src/Camera/QGCCameraManager.cc
+@@ -162,7 +162,7 @@ void QGCCameraManager::_mavlinkMessageReceived(const mavlink_message_t &message)
+     // and camera-related messages proxied by the autopilot.
+     const bool fromAutopilot = message.compid == MAV_COMP_ID_AUTOPILOT1;
+     const bool fromCamera = (message.compid >= MAV_COMP_ID_CAMERA) && (message.compid <= MAV_COMP_ID_CAMERA6);
+-    if ((message.sysid == _vehicle->id()) && (fromAutopilot || fromCamera)) {
++    if ((message.sysid == static_cast<uint32_t>(_vehicle->id())) && (fromAutopilot || fromCamera)) {
+         switch (message.msgid) {
+         case MAVLINK_MSG_ID_CAMERA_CAPTURE_STATUS:
+             _handleCameraCaptureStatus(message);
+diff --git a/src/Vehicle/FTPManager.cc b/src/Vehicle/FTPManager.cc
+index 37a870f..f19746e 100644
+--- a/src/Vehicle/FTPManager.cc
++++ b/src/Vehicle/FTPManager.cc
+@@ -658,7 +658,7 @@ void FTPManager::_uploadComplete(const QString& errorMsg)
+ void FTPManager::_mavlinkMessageReceived(const mavlink_message_t& message)
+ {
+     if (message.msgid != MAVLINK_MSG_ID_FILE_TRANSFER_PROTOCOL ||
+-            message.sysid != _vehicle->id() || message.compid != _ftpCompId) {
++            message.sysid != static_cast<uint32_t>(_vehicle->id()) || message.compid != _ftpCompId) {
+         return;
+     }
+ 
