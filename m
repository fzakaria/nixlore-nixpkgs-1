From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/74] qgroundcontrol: fix remaining -Werror=sign-compare/array-bounds build failures
Date: Fri, 30 May 2025 07:00:14 +0000
Message-ID: <412266.patch.79440b85091f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/79440b85091f94b2a8c6e4e520b745f997d9a178
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mavlink_message_t's sysid/compid grew to uint32_t at some point while
Vehicle::id()/RemoteIDManager's _targetSystem/Vehicle's _systemID stayed
int, triggering -Werror=sign-compare in RemoteIDManager.cc, Vehicle.cc
and VehicleFactGroup.cc - the same class of genuine upstream bug
fix-sysid-vehicle-id-sign-compare.patch already covers, just in spots
that patch doesn't reach.

MAVLinkLogManager.cc's _writeUlogMessage() separately trips
-Werror=array-bounds: GCC statically misreads indexing a raw
reinterpret_cast<const uint8_t*> of QByteArray::constData() as possibly
aliasing QByteArray's shared empty-string buffer. QByteArray::at() is
bounds-checked and doesn't hit the same false positive.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../fix-mavlinklogmanager-array-bounds.patch  | 14 ++++++++++++
 .../fix-remoteidmanager-sign-compare.patch    | 22 +++++++++++++++++++
 .../fix-vehicle-sign-compare.patch            | 13 +++++++++++
 .../fix-vehiclefactgroup-sign-compare.patch   | 22 +++++++++++++++++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    | 13 +++++++++++
 5 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-mavlinklogmanager-array-bounds.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-remoteidmanager-sign-compare.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-vehicle-sign-compare.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/fix-vehiclefactgroup-sign-compare.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-mavlinklogmanager-array-bounds.patch b/pkgs/by-name/qg/qgroundcontrol/fix-mavlinklogmanager-array-bounds.patch
new file mode 100644
index 000000000000..1bb845e267a5
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-mavlinklogmanager-array-bounds.patch
@@ -0,0 +1,14 @@
+diff --git a/src/Vehicle/MAVLinkLogManager.cc b/src/Vehicle/MAVLinkLogManager.cc
+index 5476f63..73a6633 100644
+--- a/src/Vehicle/MAVLinkLogManager.cc
++++ b/src/Vehicle/MAVLinkLogManager.cc
+@@ -193,8 +193,7 @@ QByteArray MAVLinkLogProcessor::_writeUlogMessage(QByteArray &data)
+     // Write ulog data w/o integrity checking, assuming data starts with a
+     // valid ulog message. returns the remaining data at the end.
+     while (data.length() > 2) {
+-        const uint8_t *const ptr = reinterpret_cast<const uint8_t*>(data.constData());
+-        const int message_length = ptr[0] + (ptr[1] * 256) + kUlogMessageHeader;
++        const int message_length = static_cast<uint8_t>(data.at(0)) + (static_cast<uint8_t>(data.at(1)) * 256) + kUlogMessageHeader;
+         if (message_length > data.length()) {
+             break;
+         }
diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-remoteidmanager-sign-compare.patch b/pkgs/by-name/qg/qgroundcontrol/fix-remoteidmanager-sign-compare.patch
new file mode 100644
index 000000000000..306d1f02e0b7
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-remoteidmanager-sign-compare.patch
@@ -0,0 +1,22 @@
+diff --git a/src/Vehicle/RemoteIDManager.cc b/src/Vehicle/RemoteIDManager.cc
+index d367f42..49331c0 100644
+--- a/src/Vehicle/RemoteIDManager.cc
++++ b/src/Vehicle/RemoteIDManager.cc
+@@ -82,7 +82,7 @@ void RemoteIDManager::_handleArmStatus(mavlink_message_t& message)
+     }
+ 
+     // Sanity check, only get messages from same sysid
+-    if (_vehicle->id() != message.sysid) {
++    if (static_cast<uint32_t>(_vehicle->id()) != message.sysid) {
+         return;
+     }
+ 
+@@ -93,7 +93,7 @@ void RemoteIDManager::_handleArmStatus(mavlink_message_t& message)
+     }
+ 
+     // We set the targetsystem
+-    if (_targetSystem != message.sysid) {
++    if (static_cast<uint32_t>(_targetSystem) != message.sysid) {
+         _targetSystem = message.sysid;
+         qCDebug(RemoteIDManagerLog) << "Subscribing to ODID messages coming from system " << _targetSystem;
+     }
diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-vehicle-sign-compare.patch b/pkgs/by-name/qg/qgroundcontrol/fix-vehicle-sign-compare.patch
new file mode 100644
index 000000000000..c0df9c9a7e14
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-vehicle-sign-compare.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Vehicle/Vehicle.cc b/src/Vehicle/Vehicle.cc
+index f9ffe2e..8cbc6ed 100644
+--- a/src/Vehicle/Vehicle.cc
++++ b/src/Vehicle/Vehicle.cc
+@@ -524,7 +524,7 @@ void Vehicle::resetCounters()
+ 
+ void Vehicle::_mavlinkMessageReceived(LinkInterface* link, mavlink_message_t message)
+ {
+-    if (message.sysid != _systemID && message.sysid != 0) {
++    if (message.sysid != static_cast<uint32_t>(_systemID) && message.sysid != 0) {
+         // We allow RADIO_STATUS messages which come from a link the vehicle is using to pass through and be handled
+         if (!(message.msgid == MAVLINK_MSG_ID_RADIO_STATUS && _vehicleLinkManager->containsLink(link))) {
+             return;
diff --git a/pkgs/by-name/qg/qgroundcontrol/fix-vehiclefactgroup-sign-compare.patch b/pkgs/by-name/qg/qgroundcontrol/fix-vehiclefactgroup-sign-compare.patch
new file mode 100644
index 000000000000..07bc31d536b3
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/fix-vehiclefactgroup-sign-compare.patch
@@ -0,0 +1,22 @@
+diff --git a/src/Vehicle/FactGroups/VehicleFactGroup.cc b/src/Vehicle/FactGroups/VehicleFactGroup.cc
+index 09540ec..943eb2b 100644
+--- a/src/Vehicle/FactGroups/VehicleFactGroup.cc
++++ b/src/Vehicle/FactGroups/VehicleFactGroup.cc
+@@ -128,7 +128,7 @@ void VehicleFactGroup::_handleAttitudeWorker(double rollRadians, double pitchRad
+ 
+ void VehicleFactGroup::_handleAttitude(Vehicle *vehicle, const mavlink_message_t &message)
+ {
+-    if ((message.sysid != vehicle->id()) || (message.compid != vehicle->compId())) {
++    if ((message.sysid != static_cast<uint32_t>(vehicle->id())) || (message.compid != vehicle->compId())) {
+         return;
+     }
+ 
+@@ -160,7 +160,7 @@ void VehicleFactGroup::_handleAltitude(const mavlink_message_t &message)
+ void VehicleFactGroup::_handleAttitudeQuaternion(Vehicle *vehicle, const mavlink_message_t &message)
+ {
+     // only accept the attitude message from the vehicle's flight controller
+-    if ((message.sysid != vehicle->id()) || (message.compid != vehicle->compId())) {
++    if ((message.sysid != static_cast<uint32_t>(vehicle->id())) || (message.compid != vehicle->compId())) {
+         return;
+     }
+ 
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 433ffccb3ad7..a0e21bb8b505 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -118,6 +118,19 @@ stdenv.mkDerivation (finalAttrs: {
     # compiler/flag combination upstream tests against flags it). Cast to
     # match types instead of touching the actual comparison semantics.
     ./fix-sysid-vehicle-id-sign-compare.patch
+    # Same -Werror=sign-compare issue as fix-sysid-vehicle-id-sign-compare.patch
+    # above (mavlink_message_t's sysid is uint32_t, Vehicle::id()/_targetSystem
+    # are int), in two spots that patch doesn't cover.
+    ./fix-remoteidmanager-sign-compare.patch
+    # GCC's -Warray-bounds misreads the raw-pointer indexing into
+    # QByteArray::constData() here as possibly aliasing QByteArray's shared
+    # empty-string buffer (a static const char[1]); QByteArray::at() is
+    # bounds-checked and doesn't trip the same false positive.
+    ./fix-mavlinklogmanager-array-bounds.patch
+    # Same -Werror=sign-compare issue again, in Vehicle.cc and
+    # VehicleFactGroup.cc.
+    ./fix-vehicle-sign-compare.patch
+    ./fix-vehiclefactgroup-sign-compare.patch
     # src/FirmwarePlugin/APM/CMakeLists.txt's ArduPilotParams CPMAddPackage
     # floats on ArduPilot's default branch with no pin at all (GIT_TAG
     # main) and is DOWNLOAD_ONLY - no find_package attempt, just a plain
