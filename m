From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] home-assistant-custom-{components,lovelace-modules}: implement auto-calling
Date: Sat, 07 Sep 2024 04:02:56 +0000
Message-ID: <340251.patch.02cc60e9d8b8@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/02cc60e9d8b82c6fe30d743fe1fd3ef3ec533202
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kill the tedious work of setting up attributes manually.
---
 .../autocalling-package-set.nix               | 21 +++++
 .../custom-components/default.nix             | 86 ++-----------------
 .../custom-lovelace-modules/default.nix       | 47 ++--------
 3 files changed, 35 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/autocalling-package-set.nix

diff --git a/pkgs/servers/home-assistant/autocalling-package-set.nix b/pkgs/servers/home-assistant/autocalling-package-set.nix
new file mode 100644
index 000000000000..a0af97a60c89
--- /dev/null
+++ b/pkgs/servers/home-assistant/autocalling-package-set.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  callPackage,
+  baseDirectory,
+}:
+
+let
+  inherit (lib)
+    filterAttrs
+    mapAttrs'
+    nameValuePair
+    ;
+
+  inherit (builtins)
+    readDir
+    ;
+
+  toPackageAttribute =
+    dir: type: nameValuePair dir (callPackage (baseDirectory + "/${dir}/default.nix") { });
+in
+mapAttrs' toPackageAttribute (filterAttrs (_: type: type == "directory") (readDir baseDirectory))
diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index bd819ad0c36b..9bf14fc8fc3e 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -1,82 +1,10 @@
-{ callPackage
-}:
-
 {
-  adaptive_lighting = callPackage ./adaptive_lighting {};
-
-  alarmo = callPackage ./alarmo {};
-
-  auth-header = callPackage ./auth-header {};
-
-  awtrix = callPackage ./awtrix {};
-
-  better_thermostat = callPackage ./better_thermostat {};
-
-  dwd = callPackage ./dwd { };
-
-  elevenlabs_tts = callPackage ./elevenlabs_tts {};
-
-  emporia_vue = callPackage ./emporia_vue {};
-
-  epex_spot = callPackage ./epex_spot {};
-
-  frigate = callPackage ./frigate {};
-
-  garmin_connect = callPackage ./garmin_connect {};
-
-  govee-lan = callPackage ./govee-lan {};
-
-  gpio = callPackage ./gpio {};
-
-  homematicip_local = callPackage ./homematicip_local { };
-
-  indego = callPackage ./indego { };
-
-  local_luftdaten = callPackage ./local_luftdaten { };
-
-  localtuya = callPackage ./localtuya {};
-
-  mass = callPackage ./mass { };
-
-  midea_ac_lan = callPackage ./midea_ac_lan {};
-
-  midea-air-appliances-lan = callPackage ./midea-air-appliances-lan {};
-
-  miele = callPackage ./miele {};
-
-  moonraker = callPackage ./moonraker {};
-
-  ntfy = callPackage ./ntfy {};
-
-  omnik_inverter = callPackage ./omnik_inverter {};
-
-  prometheus_sensor = callPackage ./prometheus_sensor {};
-
-  samsungtv-smart = callPackage ./samsungtv-smart {};
-
-  sensi = callPackage ./sensi {};
-
-  smartir = callPackage ./smartir {};
-
-  smartthinq-sensors = callPackage ./smartthinq-sensors {};
-
-  solis-sensor = callPackage ./solis-sensor {};
-
-  somweb = callPackage ./somweb {};
-
-  spook = callPackage ./spook {};
-
-  tuya_local = callPackage ./tuya_local {};
-
-  volkswagen_we_connect_id = callPackage ./volkswagen_we_connect_id { };
-
-  volkswagencarnet = callPackage ./volkswagencarnet { };
-
-  waste_collection_schedule = callPackage ./waste_collection_schedule {};
-
-  xiaomi_gateway3 = callPackage ./xiaomi_gateway3 {};
-
-  xiaomi_miot = callPackage ./xiaomi_miot {};
+  callPackage,
+  lib,
+  ...
+}:
 
-  yassi = callPackage ./yassi {};
+import ../autocalling-package-set.nix {
+  inherit callPackage lib;
+  baseDirectory = ./.;
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index 6271c3681bb1..dabe45b7ce87 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -1,46 +1,13 @@
 {
+  callPackage,
   lib,
   pkgs,
-  callPackage,
+  ...
 }:
 
-{
-  apexcharts-card = callPackage ./apexcharts-card { };
-
-  atomic-calendar-revive = callPackage ./atomic-calendar-revive { };
-
-  button-card = callPackage ./button-card { };
-
-  card-mod = callPackage ./card-mod { };
-
-  decluttering-card = callPackage ./decluttering-card { };
-
-  hourly-weather = callPackage ./hourly-weather { };
-
-  lg-webos-remote-control = callPackage ./lg-webos-remote-control { };
-
-  light-entity-card = callPackage ./light-entity-card { };
-
-  mini-graph-card = callPackage ./mini-graph-card {};
-
-  mini-media-player = callPackage ./mini-media-player {};
-
-  multiple-entity-row = callPackage ./multiple-entity-row { };
-
-  mushroom = callPackage ./mushroom { };
-
-  rmv-card = callPackage ./rmv-card { };
-
-  template-entity-row = callPackage ./template-entity-row { };
-
-  universal-remote-card = callPackage ./universal-remote-card { };
-
-  valetudo-map-card = callPackage ./valetudo-map-card { };
-
-  zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmap { };
-}
-// lib.optionalAttrs pkgs.config.allowAliases {
-  android-tv-card =
-    lib.warn "`home-assistant-custom-lovelace-modules.android-tv-card` has been renamed to `universal-remote-card`"
-    pkgs.home-assistant-custom-lovelace-modules.universal-remote-card;
+(import ../autocalling-package-set.nix {
+  inherit callPackage lib;
+  baseDirectory = ./.;
+}) // lib.optionalAttrs pkgs.config.allowAliases {
+  android-tv-card = lib.warn "`home-assistant-custom-lovelace-modules.android-tv-card` has been renamed to `universal-remote-card`" pkgs.home-assistant-custom-lovelace-modules.universal-remote-card;
 }
