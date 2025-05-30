From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/74] qgroundcontrol: fix GPSDriverUBX::Settings designated initializer
Date: Fri, 30 May 2025 07:00:13 +0000
Message-ID: <412266.patch.4e1ed9732184@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/4e1ed97321844384a34994da17b65cb09f7bed82
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.heading_offset isn't a real field on px4-gpsdrivers' Settings struct;
.uart1_baudrate is the field that was actually missing an initializer
(-Werror=missing-field-initializers).

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../qg/qgroundcontrol/use-px4-gpsdrivers.patch    | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch b/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch
index 0378a6cce134..d59ea8b8e0fc 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-px4-gpsdrivers.patch
@@ -98,19 +98,28 @@ index 5110764..f919aa9 100644
      satellite_info_s _satelliteInfo{};
  };
 diff --git a/src/GPS/Driver/GPSDriver.cc b/src/GPS/Driver/GPSDriver.cc
-index 130d1c7..87f9c2a 100644
+index 130d1c7..17fa991 100644
 --- a/src/GPS/Driver/GPSDriver.cc
 +++ b/src/GPS/Driver/GPSDriver.cc
 @@ -15,7 +15,8 @@
  #include <utility>
-
+ 
  QGC_LOGGING_CATEGORY(GPSDriverLog, "GPS.GPSDriver")
 -QGC_LOGGING_CATEGORY(GPSDriversLog, "GPS.Drivers") // backs the px4 GPS_INFO/WARN/ERR macros in definitions.h
 +// GPSDriversLog is gone: it backed GPS_INFO/WARN/ERR in QGC's own, now-deleted
 +// definitions.h - px4-gpsdrivers' own definitions.h defines those via fprintf.
-
+ 
  namespace {
  int callbackTrampoline(GPSCallbackType type, void *data1, int data2, void *user)
+@@ -52,7 +53,7 @@ bool GPSDriver::configure()
+             .min_cno = 0,
+             .min_elev = 0,
+             .output_rate = 0,
+-            .heading_offset = 0.0f,
++            .uart1_baudrate = 0,
+             .uart2_baudrate = 57600,
+             .ppk_output = false,
+             .jam_det_sensitivity_hi = false,
 diff --git a/src/GPS/GPSProvider.h b/src/GPS/GPSProvider.h
 index b5bc892..7d9b35c 100644
 --- a/src/GPS/GPSProvider.h
