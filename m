From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/74] qgroundcontrol: fix Qt6/mavlink/libevents forward-compat breaks
Date: Fri, 30 May 2025 06:59:43 +0000
Message-ID: <412266.patch.dfbfdef947d0@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/dfbfdef947d015ffa5d8bc8d9b46b0d93844f366
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three independent upstream dependencies moved on since QGC v5.0.2's
release and now disagree with what QGC v5.0.2 itself expects:

- Qt6 6.9+ made QFlags's implicit int conversion explicit-only,
  breaking two QString::arg() overload resolutions (one for a plain
  flag value, one for a QByteArray-indexed char).
- libevents' send_request_event_message callback grew a
  target_system_id parameter for wide (>255) MAVLink system IDs.
- mavlink's unstable "development" dialect renamed CONTROL_STATUS's
  sysid_in_control field to gcs_main and added gcs_secondary/flags.

None of these are Nix-specific; they're exactly what pinning to an
older commit/version of each dependency would normally paper over,
but bumping those dependencies (rather than pinning backward) is
what nixpkgs should do.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../libevents-wide-target-system.patch        | 39 +++++++++++++++++++
 .../mavlink-control-status-field-rename.patch | 15 +++++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    | 22 +++++++++++
 .../qbytearray-char-arg-overload.patch        | 13 +++++++
 .../qgroundcontrol/qflags-arg-overload.patch  | 13 +++++++
 5 files changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch b/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
new file mode 100644
index 000000000000..7aeb64dc306f
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/libevents-wide-target-system.patch
@@ -0,0 +1,39 @@
+diff --git a/src/MAVLink/LibEvents/EventHandler.h b/src/MAVLink/LibEvents/EventHandler.h
+index 1111111..2222222 100644
+--- a/src/MAVLink/LibEvents/EventHandler.h
++++ b/src/MAVLink/LibEvents/EventHandler.h
+@@ -21,7 +21,7 @@
+ {
+     Q_OBJECT
+ public:
+-    using send_request_event_message_f = std::function<void(const mavlink_request_event_t& msg)>;
++    using send_request_event_message_f = std::function<void(const mavlink_request_event_t& msg, uint32_t targetSystemId)>;
+     using handle_event_f = std::function<void(std::unique_ptr<events::parser::ParsedEvent>)>;
+ 
+     EventHandler(QObject* parent, const QString& profile, handle_event_f handleEventCB,
+diff --git a/src/Vehicle/Vehicle.cc b/src/Vehicle/Vehicle.cc
+index 1111111..2222222 100644
+--- a/src/Vehicle/Vehicle.cc
++++ b/src/Vehicle/Vehicle.cc
+@@ -1230,15 +1230,18 @@
+     if (eventData == _events.end()) {
+         // add new component
+ 
+-        auto sendRequestEventMessageCB = [this](const mavlink_request_event_t& msg) {
++        auto sendRequestEventMessageCB = [this](const mavlink_request_event_t& msg, uint32_t targetSystemId) {
+             SharedLinkInterfacePtr sharedLink = vehicleLinkManager()->primaryLink().lock();
+             if (sharedLink) {
+                 mavlink_message_t message;
+-                mavlink_msg_request_event_encode_chan(MAVLinkProtocol::instance()->getSystemId(),
++                // Use pack_chan (rather than encode_chan, which would just copy the
++                // already-narrowed/sentineled msg.target_system back out) so a wide
++                // target_system_id still ends up correctly in the extended header.
++                mavlink_msg_request_event_pack_chan(MAVLinkProtocol::instance()->getSystemId(),
+                         MAVLinkProtocol::getComponentId(),
+                         sharedLink->mavlinkChannel(),
+                         &message,
+-                        &msg);
++                        targetSystemId, msg.target_component, msg.first_sequence, msg.last_sequence);
+                 sendMessageOnLinkThreadSafe(sharedLink.get(), message);
+             }
+         };
diff --git a/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch b/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
new file mode 100644
index 000000000000..c110b2cca1c8
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/mavlink-control-status-field-rename.patch
@@ -0,0 +1,15 @@
+diff --git a/src/Vehicle/Vehicle.cc b/src/Vehicle/Vehicle.cc
+index 1111111..2222222 100644
+--- a/src/Vehicle/Vehicle.cc
++++ b/src/Vehicle/Vehicle.cc
+@@ -4094,8 +4094,8 @@
+         updateControlStatusSignals = true;
+     }
+ 
+-    if (_sysid_in_control != controlStatus.sysid_in_control) {
+-        _sysid_in_control = controlStatus.sysid_in_control;
++    if (_sysid_in_control != controlStatus.gcs_main) {
++        _sysid_in_control = controlStatus.gcs_main;
+         updateControlStatusSignals = true;
+     }
+ 
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 271db5c08ad3..05597039b828 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -81,6 +81,28 @@ stdenv.mkDerivation (finalAttrs: {
     # (another case of relying on transitive inclusion that doesn't hold
     # here). TODO: Upstream.
     ./missing-unistd-include.patch
+    # Newer Qt6 (6.9+; we're on 6.12, past QGC_QT_MAXIMUM_VERSION's 6.8.3
+    # cap, which we override) made QFlags's implicit int conversion
+    # explicit-only, breaking this QString::arg() overload resolution. A
+    # real forward-compat gap, not Nix-specific. TODO: Upstream.
+    ./qflags-arg-overload.patch
+    # libevents' ReceiveProtocol::Callbacks::send_request_event_message grew
+    # a target_system_id parameter (to support wide, >255 system IDs via
+    # MAVLink's extended header) since QGC v5.0.2's release; update the one
+    # callback that implements it to match, using the wide-target-aware
+    # pack_chan function libevents' own doc comment says to use.
+    ./libevents-wide-target-system.patch
+    # mavlink's (unstable, "development"-dialect) CONTROL_STATUS message had
+    # its sysid_in_control field renamed to gcs_main (plus new flags/
+    # gcs_secondary fields) since QGC v5.0.2's release. development-dialect
+    # messages are explicitly unstable upstream (see src/MAVLink/
+    # CMakeLists.txt's own comment); not Nix-specific.
+    ./mavlink-control-status-field-rename.patch
+    # Same QString::arg() overload-resolution issue as
+    # qflags-arg-overload.patch, here for a QByteArray-indexed char (newer
+    # Qt6 is stricter about implicit char->integer promotion in arg()'s
+    # overload set). TODO: Upstream.
+    ./qbytearray-char-arg-overload.patch
   ];
 
   # Never let a vendored copy of a dependency's sources (checked into QGC's
diff --git a/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch b/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
new file mode 100644
index 000000000000..d875e87a762d
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/qbytearray-char-arg-overload.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Vehicle/VehicleSetup/Bootloader.cc b/src/Vehicle/VehicleSetup/Bootloader.cc
+index 1111111..2222222 100644
+--- a/src/Vehicle/VehicleSetup/Bootloader.cc
++++ b/src/Vehicle/VehicleSetup/Bootloader.cc
+@@ -651,7 +651,7 @@
+             
+             for (int i=0; i<bytesToRead; i++) {
+                 if ((uint8_t)imageBytes[bytesIndex + i] != readBuf[i]) {
+-                    _errorString = tr("Compare failed: expected(0x%1) actual(0x%2) at address: 0x%3").arg(imageBytes[bytesIndex + i], 2, 16, QLatin1Char('0')).arg(readBuf[i], 2, 16, QLatin1Char('0')).arg(readAddress + i, 8, 16, QLatin1Char('0'));
++                    _errorString = tr("Compare failed: expected(0x%1) actual(0x%2) at address: 0x%3").arg((uint8_t)imageBytes[bytesIndex + i], 2, 16, QLatin1Char('0')).arg(readBuf[i], 2, 16, QLatin1Char('0')).arg(readAddress + i, 8, 16, QLatin1Char('0'));
+                     return false;
+                 }
+             }
diff --git a/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch b/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch
new file mode 100644
index 000000000000..02de81f8bed0
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/qflags-arg-overload.patch
@@ -0,0 +1,13 @@
+diff --git a/src/ADSB/ADSBVehicle.cc b/src/ADSB/ADSBVehicle.cc
+index 1111111..2222222 100644
+--- a/src/ADSB/ADSBVehicle.cc
++++ b/src/ADSB/ADSBVehicle.cc
+@@ -36,7 +36,7 @@
+         return;
+     }
+ 
+-    qCDebug(ADSBVehicleLog) << "Updating" << QStringLiteral("%1 Flags: %2").arg(vehicleInfo.icaoAddress, 0, 16).arg(vehicleInfo.availableFlags, 0, 2);
++    qCDebug(ADSBVehicleLog) << "Updating" << QStringLiteral("%1 Flags: %2").arg(vehicleInfo.icaoAddress, 0, 16).arg(vehicleInfo.availableFlags.toInt(), 0, 2);
+ 
+     if (vehicleInfo.availableFlags & ADSB::LocationAvailable) {
+         if (!QGC::fuzzyCompare(vehicleInfo.location.latitude(), coordinate().latitude()) || !QGC::fuzzyCompare(vehicleInfo.location.longitude(), coordinate().longitude())) {
