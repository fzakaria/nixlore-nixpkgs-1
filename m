From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: 2024.6.0 -> 2024.6.1
Date: Fri, 07 Jun 2024 20:25:35 +0000
Message-ID: <318088.patch.53af10818fe1@nixpkgs.nixlore.dev>
In-Reply-To: <318088@nixpkgs.nixlore.dev>
References: <318088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318088/commits/53af10818fe172380f115f4127dac67c2a967652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/core/releases/tag/2024.6.1
---
 .../home-assistant/component-packages.nix     | 269 +-----------------
 pkgs/servers/home-assistant/default.nix       |   7 +-
 2 files changed, 5 insertions(+), 271 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 6c600f0f5acb..c4ef0e60adcc 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2024.6.0";
+  version = "2024.6.1";
   components = {
     "3_day_blinds" = ps: with ps; [
     ];
@@ -84,7 +84,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -113,7 +112,6 @@
     ];
     "aladdin_connect" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ]; # missing inputs: genie-partner-sdk
@@ -123,10 +121,8 @@
       adext
     ];
     "alert" = ps: with ps; [
-      isal
     ];
     "alexa" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "alpha_vantage" = ps: with ps; [
@@ -155,7 +151,6 @@
     ];
     "analytics" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -197,14 +192,12 @@
       aioapcaccess
     ];
     "api" = ps: with ps; [
-      isal
     ];
     "appalachianpower" = ps: with ps; [
     ];
     "apple_tv" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       pyatv
       sqlalchemy
@@ -212,7 +205,6 @@
     ];
     "application_credentials" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -252,7 +244,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -275,7 +266,6 @@
     "arve" = ps: with ps; [
     ]; # missing inputs: asyncarve
     "arwn" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "aseko_pool_live" = ps: with ps; [
@@ -285,7 +275,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       webrtc-noise-gain
     ];
@@ -326,10 +315,8 @@
       pyaussiebb
     ];
     "auth" = ps: with ps; [
-      isal
     ];
     "automation" = ps: with ps; [
-      isal
     ];
     "avea" = ps: with ps; [
       avea
@@ -345,7 +332,6 @@
     ];
     "axis" = ps: with ps; [
       axis
-      isal
       paho-mqtt
     ];
     "azure_data_explorer" = ps: with ps; [
@@ -361,7 +347,6 @@
     ];
     "backup" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       securetar
       sqlalchemy
@@ -434,7 +419,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -457,7 +441,6 @@
       dbus-fast
       fnv-hash-fast
       habluetooth
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -481,7 +464,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -508,7 +490,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -532,7 +513,6 @@
       boschshcpy
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       zeroconf
@@ -591,7 +571,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -613,10 +592,8 @@
       caldav
     ];
     "calendar" = ps: with ps; [
-      isal
     ];
     "camera" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "canary" = ps: with ps; [
@@ -630,7 +607,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       plexapi
       plexauth
@@ -677,7 +653,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       python-matter-server
@@ -720,7 +695,6 @@
     "coned" = ps: with ps; [
     ];
     "config" = ps: with ps; [
-      isal
     ];
     "configurator" = ps: with ps; [
     ];
@@ -730,7 +704,6 @@
     "conversation" = ps: with ps; [
       hassil
       home-assistant-intents
-      isal
     ];
     "coolmaster" = ps: with ps; [
       pycoolmasternet-async
@@ -753,7 +726,6 @@
       crownstone-sse
       crownstone-uart
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -812,7 +784,6 @@
       home-assistant-frontend
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       numpy
       pillow
@@ -839,7 +810,6 @@
       fnv-hash-fast
       hassil
       home-assistant-intents
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -855,7 +825,6 @@
       devialet
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       zeroconf
@@ -864,7 +833,6 @@
     ];
     "device_sun_light_trigger" = ps: with ps; [
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -875,7 +843,6 @@
       devolo-home-control-api
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       zeroconf
@@ -892,10 +859,8 @@
       cached-ipaddress
     ];
     "diagnostics" = ps: with ps; [
-      isal
     ];
     "dialogflow" = ps: with ps; [
-      isal
     ];
     "diaz" = ps: with ps; [
     ];
@@ -929,7 +894,6 @@
       fnv-hash-fast
       getmac
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -937,7 +901,6 @@
       async-upnp-client
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -945,7 +908,6 @@
       aiodns
     ];
     "dominos" = ps: with ps; [
-      isal
     ]; # missing inputs: pizzapi
     "doods" = ps: with ps; [
       pillow
@@ -953,7 +915,6 @@
     ];
     "doorbird" = ps: with ps; [
       doorbirdpy
-      isal
     ];
     "dooya" = ps: with ps; [
     ];
@@ -975,7 +936,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       py-dormakaba-dkey
@@ -994,14 +954,12 @@
     ];
     "drop_connect" = ps: with ps; [
       dropmqttapi
-      isal
       paho-mqtt
     ];
     "dsmr" = ps: with ps; [
       dsmr-parser
     ];
     "dsmr_reader" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "dte_energy_bridge" = ps: with ps; [
@@ -1028,7 +986,6 @@
       dynalite-panel
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -1062,7 +1019,6 @@
     ]; # missing inputs: py-sucks
     "ecowitt" = ps: with ps; [
       aioecowitt
-      isal
     ];
     "eddystone_temperature" = ps: with ps; [
     ]; # missing inputs: beacontools
@@ -1084,7 +1040,6 @@
     ]; # missing inputs: pyElectra
     "electric_kiwi" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ]; # missing inputs: electrickiwi-api
@@ -1098,7 +1053,6 @@
       elkm1-lib
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1110,7 +1064,6 @@
     ];
     "elvia" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ]; # missing inputs: elvia
@@ -1127,7 +1080,6 @@
     "emulated_hue" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1138,7 +1090,6 @@
       emulated-roku
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1148,7 +1099,6 @@
     ];
     "energy" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1204,7 +1154,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1234,7 +1183,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1267,7 +1215,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1329,13 +1276,11 @@
       file-read-backwards
     ];
     "file_upload" = ps: with ps; [
-      isal
     ];
     "filesize" = ps: with ps; [
     ];
     "filter" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1353,7 +1298,6 @@
     "fitbit" = ps: with ps; [
       fitbit
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1382,7 +1326,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1424,7 +1367,6 @@
       flux-led
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1441,7 +1383,6 @@
     ];
     "forked_daapd" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       spotipy
       sqlalchemy
@@ -1453,7 +1394,6 @@
       libpyfoscam
     ];
     "foursquare" = ps: with ps; [
-      isal
     ];
     "free_mobile" = ps: with ps; [
     ]; # missing inputs: freesms
@@ -1470,7 +1410,6 @@
       fnv-hash-fast
       fritzconnection
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       xmltodict
@@ -1489,7 +1428,6 @@
     "frontend" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -1500,7 +1438,6 @@
     "fujitsu_anywair" = ps: with ps; [
     ];
     "fully_kiosk" = ps: with ps; [
-      isal
       paho-mqtt
       python-fullykiosk
     ];
@@ -1534,7 +1471,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1552,14 +1488,12 @@
     ];
     "generic" = ps: with ps; [
       ha-av
-      isal
       pillow
     ];
     "generic_hygrostat" = ps: with ps; [
     ];
     "generic_thermostat" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1577,12 +1511,10 @@
     "geocaching" = ps: with ps; [
       fnv-hash-fast
       geocachingapi
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "geofency" = ps: with ps; [
-      isal
     ];
     "geonetnz_quakes" = ps: with ps; [
       aio-geojson-geonetnz-quakes
@@ -1617,14 +1549,12 @@
       fnv-hash-fast
       gcal-sync
       ical
-      isal
       oauth2client
       psutil-home-assistant
       sqlalchemy
     ];
     "google_assistant" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       python-matter-server
       pyturbojpeg
@@ -1633,7 +1563,6 @@
     "google_assistant_sdk" = ps: with ps; [
       fnv-hash-fast
       gassist-text
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1647,7 +1576,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       voluptuous-openapi
       webrtc-noise-gain
@@ -1655,7 +1583,6 @@
     "google_mail" = ps: with ps; [
       fnv-hash-fast
       google-api-python-client
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1668,14 +1595,12 @@
     "google_sheets" = ps: with ps; [
       fnv-hash-fast
       gspread
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "google_tasks" = ps: with ps; [
       fnv-hash-fast
       google-api-python-client
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1706,7 +1631,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -1719,7 +1643,6 @@
       fnv-hash-fast
       govee-local-api
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1727,7 +1650,6 @@
       gps3
     ];
     "gpslogger" = ps: with ps; [
-      isal
     ];
     "graphite" = ps: with ps; [
     ];
@@ -1735,7 +1657,6 @@
       fnv-hash-fast
       greeclimate
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1746,7 +1667,6 @@
     ]; # missing inputs: greenwavereality
     "group" = ps: with ps; [
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -1766,7 +1686,6 @@
       habitipy
     ];
     "hardkernel" = ps: with ps; [
-      isal
       psutil-home-assistant
     ];
     "hardware" = ps: with ps; [
@@ -1779,7 +1698,6 @@
       aioharmony
     ];
     "hassio" = ps: with ps; [
-      isal
     ];
     "havana_shade" = ps: with ps; [
     ];
@@ -1815,13 +1733,11 @@
     ];
     "history" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "history_stats" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1842,7 +1758,6 @@
     "home_connect" = ps: with ps; [
       fnv-hash-fast
       homeconnect
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -1855,7 +1770,6 @@
     "homeassistant_green" = ps: with ps; [
       bellows
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       pyserial
@@ -1873,7 +1787,6 @@
     "homeassistant_hardware" = ps: with ps; [
       bellows
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       pyserial
@@ -1891,7 +1804,6 @@
     "homeassistant_sky_connect" = ps: with ps; [
       bellows
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       pyserial
@@ -1909,7 +1821,6 @@
     "homeassistant_yellow" = ps: with ps; [
       bellows
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       pyserial
@@ -1930,7 +1841,6 @@
       ha-ffmpeg
       hap-python
       ifaddr
-      isal
       psutil-home-assistant
       pyqrcode
       pyturbojpeg
@@ -1956,7 +1866,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyroute2
@@ -1988,11 +1897,9 @@
       python-hpilo
     ];
     "html5" = ps: with ps; [
-      isal
       pywebpush
     ];
     "http" = ps: with ps; [
-      isal
     ];
     "huawei_lte" = ps: with ps; [
       huawei-lte-api
@@ -2015,7 +1922,6 @@
     "husqvarna_automower" = ps: with ps; [
       aioautomower
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -2060,7 +1966,6 @@
       home-assistant-intents
       ibeacon-ble
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2090,7 +1995,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2102,7 +2006,6 @@
     "idteck_prox" = ps: with ps; [
     ]; # missing inputs: rfk101py
     "ifttt" = ps: with ps; [
-      isal
       pyfttt
     ];
     "iglo" = ps: with ps; [
@@ -2114,19 +2017,15 @@
       defusedxml
     ]; # missing inputs: ihcsdk
     "image" = ps: with ps; [
-      isal
     ];
     "image_processing" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "image_upload" = ps: with ps; [
-      isal
       pillow
     ];
     "imap" = ps: with ps; [
       aioimaplib
-      isal
     ];
     "imgw_pib" = ps: with ps; [
     ]; # missing inputs: imgw_pib
@@ -2148,7 +2047,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2185,7 +2083,6 @@
       home-assistant-intents
       ifaddr
       inkbird-ble
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2212,7 +2109,6 @@
       fnv-hash-fast
       home-assistant-frontend
       insteon-frontend-home-assistant
-      isal
       pillow
       psutil-home-assistant
       pyinsteon
@@ -2226,7 +2122,6 @@
       intellifire4py
     ];
     "intent" = ps: with ps; [
-      isal
     ];
     "intent_script" = ps: with ps; [
     ];
@@ -2236,7 +2131,6 @@
     "ios" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       zeroconf
@@ -2327,7 +2221,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       kegtron-ble
       mutagen
       psutil-home-assistant
@@ -2363,7 +2256,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pymicrobot
@@ -2378,7 +2270,6 @@
     ];
     "kitchen_sink" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -2391,7 +2282,6 @@
     "knx" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       knx-frontend
       pillow
       psutil-home-assistant
@@ -2400,11 +2290,9 @@
       xknxproject
     ];
     "kodi" = ps: with ps; [
-      isal
       pykodi
     ];
     "konnected" = ps: with ps; [
-      isal
       konnected
     ];
     "kostal_plenticore" = ps: with ps; [
@@ -2445,7 +2333,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       lmcloud
       mutagen
       psutil-home-assistant
@@ -2458,13 +2345,11 @@
     "lametric" = ps: with ps; [
       demetriek
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "landisgyr_heat_meter" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -2505,7 +2390,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       ld2410-ble
       mutagen
       psutil-home-assistant
@@ -2533,7 +2417,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2560,7 +2443,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       led-ble
       mutagen
       psutil-home-assistant
@@ -2575,7 +2457,6 @@
     "lg_netcast" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       pylgnetcast
       sqlalchemy
@@ -2594,7 +2475,6 @@
       aiolifx-themes
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -2639,7 +2519,6 @@
     "local_ip" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -2647,14 +2526,12 @@
       ical
     ];
     "locative" = ps: with ps; [
-      isal
     ];
     "lock" = ps: with ps; [
     ];
     "logbook" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -2665,7 +2542,6 @@
     ];
     "logi_circle" = ps: with ps; [
       ha-ffmpeg
-      isal
       logi-circle
     ];
     "london_air" = ps: with ps; [
@@ -2681,7 +2557,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       loqedapi
       mutagen
       psutil-home-assistant
@@ -2691,7 +2566,6 @@
       webrtc-noise-gain
     ];
     "lovelace" = ps: with ps; [
-      isal
       pillow
     ];
     "luci" = ps: with ps; [
@@ -2716,29 +2590,24 @@
     "lyric" = ps: with ps; [
       aiolyric
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "madeco" = ps: with ps; [
     ];
     "mailbox" = ps: with ps; [
-      isal
     ];
     "mailgun" = ps: with ps; [
-      isal
       pymailgunner
     ];
     "manual" = ps: with ps; [
     ];
     "manual_mqtt" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "map" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -2758,7 +2627,6 @@
     ];
     "matter" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       python-matter-server
       sqlalchemy
@@ -2789,7 +2657,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2799,14 +2666,11 @@
       zeroconf
     ]; # missing inputs: medcom-ble
     "media_extractor" = ps: with ps; [
-      isal
       yt-dlp
     ];
     "media_player" = ps: with ps; [
-      isal
     ];
     "media_source" = ps: with ps; [
-      isal
     ];
     "mediaroom" = ps: with ps; [
       pymediaroom
@@ -2834,7 +2698,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -2844,7 +2707,6 @@
       zeroconf
     ]; # missing inputs: melnor-bluetooth
     "meraki" = ps: with ps; [
-      isal
     ];
     "message_bird" = ps: with ps; [
       messagebird
@@ -2871,22 +2733,18 @@
     ]; # missing inputs: mficlient
     "microbees" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ]; # missing inputs: microBeesPy
     "microsoft" = ps: with ps; [
     ]; # missing inputs: pycsspeechtts
     "microsoft_face" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "microsoft_face_detect" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "microsoft_face_identify" = ps: with ps; [
-      isal
       pyturbojpeg
     ];
     "mijndomein_energie" = ps: with ps; [
@@ -2926,7 +2784,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       moat-ble
       mutagen
       psutil-home-assistant
@@ -2942,7 +2799,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       pillow
       psutil-home-assistant
@@ -2959,7 +2815,6 @@
     ];
     "modem_callerid" = ps: with ps; [
       fnv-hash-fast
-      isal
       phone-modem
       psutil-home-assistant
       pyserial
@@ -2979,7 +2834,6 @@
     ]; # missing inputs: pymonoprice
     "monzo" = ps: with ps; [
       fnv-hash-fast
-      isal
       monzopy
       psutil-home-assistant
       sqlalchemy
@@ -3004,7 +2858,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mopeka-iot-ble
       mutagen
       psutil-home-assistant
@@ -3017,7 +2870,6 @@
     "motion_blinds" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       motionblinds
       psutil-home-assistant
       sqlalchemy
@@ -3040,7 +2892,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -3050,7 +2901,6 @@
       zeroconf
     ]; # missing inputs: motionblindsble
     "motioneye" = ps: with ps; [
-      isal
       motioneye-client
     ];
     "motionmount" = ps: with ps; [
@@ -3060,23 +2910,18 @@
       mpd2
     ];
     "mqtt" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "mqtt_eventstream" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "mqtt_json" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "mqtt_room" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "mqtt_statestream" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "msteams" = ps: with ps; [
@@ -3094,7 +2939,6 @@
     "my" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -3102,12 +2946,10 @@
     "myq" = ps: with ps; [
     ];
     "mysensors" = ps: with ps; [
-      isal
       paho-mqtt
       pymysensors
     ];
     "mystrom" = ps: with ps; [
-      isal
       python-mystrom
     ];
     "mythicbeastsdns" = ps: with ps; [
@@ -3115,7 +2957,6 @@
     ];
     "myuplink" = ps: with ps; [
       fnv-hash-fast
-      isal
       myuplink
       psutil-home-assistant
       sqlalchemy
@@ -3134,7 +2975,6 @@
     ];
     "neato" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pybotvac
       sqlalchemy
@@ -3149,7 +2989,6 @@
       fnv-hash-fast
       google-nest-sdm
       ha-ffmpeg
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -3159,7 +2998,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       pyatmo
@@ -3178,12 +3016,10 @@
       eternalegypt
     ];
     "netio" = ps: with ps; [
-      isal
     ]; # missing inputs: pynetio
     "network" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -3229,7 +3065,6 @@
       fnv-hash-fast
       getmac
       ifaddr
-      isal
       netmap
       psutil-home-assistant
       sqlalchemy
@@ -3247,7 +3082,6 @@
       pymetno
     ];
     "notify" = ps: with ps; [
-      isal
     ];
     "notify_events" = ps: with ps; [
       notify-events
@@ -3264,7 +3098,6 @@
       nuheat
     ];
     "nuki" = ps: with ps; [
-      isal
       pynuki
     ];
     "numato" = ps: with ps; [
@@ -3304,7 +3137,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       webrtc-noise-gain
     ]; # missing inputs: ollama-hass
@@ -3315,14 +3147,12 @@
       omnilogic
     ];
     "onboarding" = ps: with ps; [
-      isal
       pillow
     ];
     "oncue" = ps: with ps; [
       aiooncue
     ];
     "ondilo_ico" = ps: with ps; [
-      isal
       ondilo
     ];
     "onewire" = ps: with ps; [
@@ -3343,7 +3173,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       openai
       voluptuous-openapi
@@ -3387,7 +3216,6 @@
     ];
     "opower" = ps: with ps; [
       fnv-hash-fast
-      isal
       opower
       psutil-home-assistant
       sqlalchemy
@@ -3412,7 +3240,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       oralb-ble
       psutil-home-assistant
@@ -3437,7 +3264,6 @@
       bellows
       fnv-hash-fast
       ifaddr
-      isal
       pillow
       psutil-home-assistant
       pyroute2
@@ -3472,7 +3298,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       paho-mqtt
       psutil-home-assistant
@@ -3497,7 +3322,6 @@
     "panel_custom" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -3505,7 +3329,6 @@
     "panel_iframe" = ps: with ps; [
       fnv-hash-fast
       home-assistant-frontend
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -3530,7 +3353,6 @@
     "persistent_notification" = ps: with ps; [
     ];
     "person" = ps: with ps; [
-      isal
       pillow
     ];
     "pge" = ps: with ps; [
@@ -3563,7 +3385,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       pyplaato
@@ -3574,12 +3395,10 @@
     ];
     "plant" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
     "plex" = ps: with ps; [
-      isal
       plexapi
       plexauth
       plexwebsocket
@@ -3593,7 +3412,6 @@
       pycketcasts
     ];
     "point" = ps: with ps; [
-      isal
       pypoint
     ];
     "poolsense" = ps: with ps; [
@@ -3622,7 +3440,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -3641,7 +3458,6 @@
     "proliphix" = ps: with ps; [
     ]; # missing inputs: proliphix
     "prometheus" = ps: with ps; [
-      isal
       prometheus-client
     ];
     "prosegur" = ps: with ps; [
@@ -3676,7 +3492,6 @@
       aiopurpleair
     ];
     "push" = ps: with ps; [
-      isal
     ];
     "pushbullet" = ps: with ps; [
       pushbullet-py
@@ -3717,7 +3532,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -3754,7 +3568,6 @@
     "rabbitair" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       python-rabbitair
       sqlalchemy
@@ -3766,7 +3579,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       python-matter-server
@@ -3797,7 +3609,6 @@
     "rainforest_raven" = ps: with ps; [
       aioraven
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -3826,7 +3637,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -3837,7 +3647,6 @@
       zeroconf
     ];
     "raspberry_pi" = ps: with ps; [
-      isal
       psutil-home-assistant
     ];
     "raspyrfm" = ps: with ps; [
@@ -3852,7 +3661,6 @@
     ];
     "recorder" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -3863,7 +3671,6 @@
       hassil
       home-assistant-frontend
       home-assistant-intents
-      isal
       mutagen
       pillow
       psutil-home-assistant
@@ -3897,11 +3704,9 @@
       renson-endura-delta
     ];
     "reolink" = ps: with ps; [
-      isal
       reolink-aio
     ];
     "repairs" = ps: with ps; [
-      isal
     ];
     "repetier" = ps: with ps; [
     ]; # missing inputs: pyrepetierng
@@ -3920,7 +3725,6 @@
       pyrfxtrx
     ];
     "rhasspy" = ps: with ps; [
-      isal
     ];
     "ridwell" = ps: with ps; [
       aioridwell
@@ -3971,12 +3775,10 @@
       rpi-bad-power
     ];
     "rss_feed_template" = ps: with ps; [
-      isal
     ];
     "rtorrent" = ps: with ps; [
     ];
     "rtsp_to_webrtc" = ps: with ps; [
-      isal
       pyturbojpeg
       rtsp-to-webrtc
     ];
@@ -3997,7 +3799,6 @@
       dbus-fast
       fnv-hash-fast
       habluetooth
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -4021,7 +3822,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4047,7 +3847,6 @@
       fnv-hash-fast
       getmac
       ifaddr
-      isal
       psutil-home-assistant
       samsungctl
       samsungtvws
@@ -4090,7 +3889,6 @@
     ]; # missing inputs: scsgate
     "search" = ps: with ps; [
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -4127,7 +3925,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4139,7 +3936,6 @@
     ];
     "sensor" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -4163,7 +3959,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4191,7 +3986,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4207,7 +4001,6 @@
     "senz" = ps: with ps; [
       aiosenz
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -4244,7 +4037,6 @@
       fnv-hash-fast
       habluetooth
       ifaddr
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -4254,7 +4046,6 @@
       shodan
     ];
     "shopping_list" = ps: with ps; [
-      isal
     ];
     "sia" = ps: with ps; [
       pysiaalarm
@@ -4308,13 +4099,11 @@
     ]; # missing inputs: goslide-api
     "slimproto" = ps: with ps; [
       aioslimproto
-      isal
     ];
     "sma" = ps: with ps; [
       pysma
     ];
     "smappee" = ps: with ps; [
-      isal
       pysmappee
     ];
     "smart_blinds" = ps: with ps; [
@@ -4332,7 +4121,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       pysmartapp
@@ -4359,7 +4147,6 @@
       snapcast
     ];
     "snips" = ps: with ps; [
-      isal
       paho-mqtt
     ];
     "snmp" = ps: with ps; [
@@ -4383,7 +4170,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4422,7 +4208,6 @@
       async-upnp-client
       fnv-hash-fast
       ifaddr
-      isal
       plexapi
       plexauth
       plexwebsocket
@@ -4440,7 +4225,6 @@
       libsoundtouch
     ];
     "spaceapi" = ps: with ps; [
-      isal
     ];
     "spc" = ps: with ps; [
       pyspcwebgw
@@ -4455,7 +4239,6 @@
     ]; # missing inputs: hass-splunk
     "spotify" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       spotipy
       sqlalchemy
@@ -4474,7 +4257,6 @@
       async-upnp-client
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -4490,7 +4272,6 @@
     ];
     "statistics" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -4505,7 +4286,6 @@
       discovery30303
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -4519,7 +4299,6 @@
     ]; # missing inputs: stookwijzer
     "stream" = ps: with ps; [
       ha-av
-      isal
       numpy
       pyturbojpeg
     ];
@@ -4527,7 +4306,6 @@
       streamlabswater
     ];
     "stt" = ps: with ps; [
-      isal
     ];
     "subaru" = ps: with ps; [
       subarulink
@@ -4582,7 +4360,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4612,7 +4389,6 @@
     "synology_chat" = ps: with ps; [
     ];
     "synology_dsm" = ps: with ps; [
-      isal
       py-synologydsm-api
     ];
     "synology_srm" = ps: with ps; [
@@ -4622,7 +4398,6 @@
     "system_bridge" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       systembridgeconnector
@@ -4630,7 +4405,6 @@
       zeroconf
     ];
     "system_health" = ps: with ps; [
-      isal
     ];
     "system_log" = ps: with ps; [
     ];
@@ -4661,7 +4435,6 @@
     ]; # missing inputs: tapsaff
     "tasmota" = ps: with ps; [
       hatasmota
-      isal
       paho-mqtt
     ];
     "tautulli" = ps: with ps; [
@@ -4676,15 +4449,12 @@
       xmltodict
     ];
     "tedee" = ps: with ps; [
-      isal
       pytedee-async
     ];
     "telegram" = ps: with ps; [
-      isal
       python-telegram-bot
     ]; # missing inputs: python-telegram-bot.optional-dependencies.socks
     "telegram_bot" = ps: with ps; [
-      isal
       python-telegram-bot
     ]; # missing inputs: python-telegram-bot.optional-dependencies.socks
     "tellduslive" = ps: with ps; [
@@ -4699,7 +4469,6 @@
     ];
     "template" = ps: with ps; [
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       sqlalchemy
@@ -4740,7 +4509,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4770,7 +4538,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4795,7 +4562,6 @@
     "thread" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       pyroute2
       python-otbr-api
@@ -4806,7 +4572,6 @@
     ];
     "tibber" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pytibber
       sqlalchemy
@@ -4834,7 +4599,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -4856,7 +4620,6 @@
     "tod" = ps: with ps; [
     ];
     "todo" = ps: with ps; [
-      isal
     ];
     "todoist" = ps: with ps; [
       todoist-api-python
@@ -4875,7 +4638,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       python-matter-server
@@ -4885,7 +4647,6 @@
       webrtc-noise-gain
     ];
     "torque" = ps: with ps; [
-      isal
     ];
     "totalconnect" = ps: with ps; [
       total-connect-client
@@ -4895,7 +4656,6 @@
     "tplink" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       python-kasa
       sqlalchemy
@@ -4909,7 +4669,6 @@
     "tplink_tapo" = ps: with ps; [
     ];
     "traccar" = ps: with ps; [
-      isal
       pytraccar
       stringcase
     ];
@@ -4950,7 +4709,6 @@
     ];
     "tts" = ps: with ps; [
       ha-ffmpeg
-      isal
       mutagen
     ];
     "tuya" = ps: with ps; [
@@ -4961,15 +4719,12 @@
       twentemilieu
     ];
     "twilio" = ps: with ps; [
-      isal
       twilio
     ];
     "twilio_call" = ps: with ps; [
-      isal
       twilio
     ];
     "twilio_sms" = ps: with ps; [
-      isal
       twilio
     ];
     "twinkly" = ps: with ps; [
@@ -4977,7 +4732,6 @@
     ];
     "twitch" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
       twitchapi
@@ -5008,7 +4762,6 @@
       unifiled
     ];
     "unifiprotect" = ps: with ps; [
-      isal
       pyunifiprotect
       unifi-discovery
     ];
@@ -5030,7 +4783,6 @@
       fnv-hash-fast
       getmac
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -5043,7 +4795,6 @@
     ];
     "usb" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -5073,7 +4824,6 @@
     ];
     "velbus" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -5132,7 +4882,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       webrtc-noise-gain
     ]; # missing inputs: voip-utils
@@ -5189,7 +4938,6 @@
       apple-weatherkit
     ];
     "webhook" = ps: with ps; [
-      isal
     ];
     "webmin" = ps: with ps; [
     ]; # missing inputs: webmin-xmlrpc
@@ -5198,7 +4946,6 @@
     ];
     "websocket_api" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -5228,7 +4975,6 @@
       hass-nabucasa
       hassil
       home-assistant-intents
-      isal
       mutagen
       psutil-home-assistant
       python-matter-server
@@ -5239,7 +4985,6 @@
     "wiz" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       pywizlight
       sqlalchemy
@@ -5267,7 +5012,6 @@
       ha-ffmpeg
       hassil
       home-assistant-intents
-      isal
       mutagen
       webrtc-noise-gain
       wyoming
@@ -5276,7 +5020,6 @@
     ];
     "xbox" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
       xbox-webapi
@@ -5308,7 +5051,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -5355,7 +5097,6 @@
       hassil
       home-assistant-intents
       ifaddr
-      isal
       mutagen
       psutil-home-assistant
       pyserial
@@ -5373,7 +5114,6 @@
       async-upnp-client
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
     ];
@@ -5389,7 +5129,6 @@
       async-upnp-client
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       yeelight
@@ -5402,7 +5141,6 @@
     ];
     "yolink" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
       yolink-api
@@ -5412,7 +5150,6 @@
     ];
     "youtube" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       sqlalchemy
       youtubeaio
@@ -5429,7 +5166,6 @@
     "zeroconf" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       zeroconf
@@ -5445,7 +5181,6 @@
     "zha" = ps: with ps; [
       bellows
       fnv-hash-fast
-      isal
       pillow
       psutil-home-assistant
       pyserial
@@ -5475,7 +5210,6 @@
     ];
     "zwave_js" = ps: with ps; [
       fnv-hash-fast
-      isal
       psutil-home-assistant
       pyserial
       pyudev
@@ -5485,7 +5219,6 @@
     "zwave_me" = ps: with ps; [
       fnv-hash-fast
       ifaddr
-      isal
       psutil-home-assistant
       sqlalchemy
       url-normalize
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ef2140d64062..ab903005f3e2 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -533,7 +533,7 @@ let
   extraBuildInputs = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2024.6.0";
+  hassVersion = "2024.6.1";
 
 in python.pkgs.buildPythonApplication rec {
   pname = "homeassistant";
@@ -551,13 +551,13 @@ in python.pkgs.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     rev = "refs/tags/${version}";
-    hash = "sha256-MO7JtWedZJCqK4kVgwxNGaEikBoFTddMSYf8ZG8e9ic=";
+    hash = "sha256-T6qmmY7AIWUHwxD/WIrr9x685jrXzQ/1brTxWZTKsmw=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-0gNwlkZoEDRk4vlX63lkpa6ykH79WxmiUeOv7oS6n2A=";
+    hash = "sha256-Qp22sOVgxpbU9mglfK+IbWRvuyYm/jR70I4YvnDuF6s=";
   };
 
   build-system = with python.pkgs; [
@@ -577,6 +577,7 @@ in python.pkgs.buildPythonApplication rec {
     "orjson"
     "pillow"
     "pyopenssl"
+    "requests"
     "sqlalchemy"
     "typing-extensions"
     "urllib3"
