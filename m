From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 14:29:07 +0000
Message-ID: <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
In-Reply-To: <400088@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088/commits/cb351d7849adf43a43436ee1dd05b88cf3ce0288
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/chasemapper.nix | 492 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/chasemapper.nix                   |  19 +
 pkgs/by-name/ch/chasemapper/package.nix       |  55 +-
 5 files changed, 559 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/chasemapper.nix
 create mode 100644 nixos/tests/chasemapper.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 616e9e6b3394..a2a62ebd88c1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1507,6 +1507,7 @@
   ./services/web-apps/castopod.nix
   ./services/web-apps/coder.nix
   ./services/web-apps/changedetection-io.nix
+  ./services/web-apps/chasemapper.nix
   ./services/web-apps/chatgpt-retrieval-plugin.nix
   ./services/web-apps/cloudlog.nix
   ./services/web-apps/code-server.nix
diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
new file mode 100644
index 000000000000..2dbcf6692f49
--- /dev/null
+++ b/nixos/modules/services/web-apps/chasemapper.nix
@@ -0,0 +1,492 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.chasemapper;
+  format = pkgs.formats.ini { };
+  chaseCfg = format.generate "horusmapper.cfg" cfg.settings;
+in
+{
+  options = {
+    services.chasemapper = {
+      enable = lib.mkEnableOption "chasemapper";
+
+      package = lib.mkPackageOption pkgs "chasemapper" { };
+
+      settings = {
+        profile_selection = {
+          profile_count = lib.mkOption {
+            default = 2;
+            description = ''
+              How many profiles have been defined
+            '';
+            type = lib.types.int;
+          };
+          default_profile = lib.mkOption {
+            default = 1;
+            description = ''
+              Index of the default profile (indexing from 1)
+            '';
+            type = lib.types.int;
+          };
+        };
+
+        profile_1 = {
+          profile_name = lib.mkOption {
+            default = "auto-rx";
+            description = ''
+              Profile name - will be shown in the web client.
+            '';
+            type = lib.types.str;
+          };
+          telemetry_source_type = lib.mkOption {
+            default = "horus_udp";
+            description = ''
+              Telemetry source type
+            '';
+            type = lib.types.str;
+          };
+          telemetry_source_port = lib.mkOption {
+            default = 55673;
+            description = ''
+              Telemetry source port (UDP)
+            '';
+            type = lib.types.int;
+          };
+          car_source_type = lib.mkOption {
+            default = "serial";
+            description = ''
+              Car position source type
+            '';
+            type = lib.types.str;
+          };
+          car_source_port = lib.mkOption {
+            default = 55672;
+            description = ''
+              Car position source port (UDP)
+            '';
+            type = lib.types.int;
+          };
+          online_tracker = lib.mkOption {
+            default = "sondehub";
+            description = ''
+              Online Tracker System
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        profile_2 = {
+          profile_name = lib.mkOption {
+            default = "horus-gui";
+            description = ''
+              Profile name
+            '';
+            type = lib.types.str;
+          };
+          telemetry_source_type = lib.mkOption {
+            default = "horus_udp";
+            description = ''
+              Telemetry source type
+            '';
+            type = lib.types.str;
+          };
+          telemetry_source_port = lib.mkOption {
+            default = 55672;
+            description = ''
+              Telemetry source port (UDP)
+            '';
+            type = lib.types.int;
+          };
+          car_source_type = lib.mkOption {
+            default = "serial";
+            description = ''
+              Car position source type
+            '';
+            type = lib.types.str;
+          };
+          car_source_port = lib.mkOption {
+            default = 55672;
+            description = ''
+              Car position source port (UDP)
+            '';
+            type = lib.types.int;
+          };
+          online_tracker = lib.mkOption {
+            default = "sondehubamateur";
+            description = ''
+              Online Tracker System
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        gpsd = {
+          gpsd_host = lib.mkOption {
+            default = "localhost";
+            description = ''
+              GPSD Host
+            '';
+            type = lib.types.str;
+          };
+          gpsd_port = lib.mkOption {
+            default = 2947;
+            description = ''
+              GPSD Port
+            '';
+            type = lib.types.int;
+          };
+        };
+
+        gps_serial = {
+          gps_port = lib.mkOption {
+            default = "/dev/ttyUSB0";
+            description = ''
+              GPS serial device
+            '';
+            type = lib.types.str;
+          };
+          gps_baud = lib.mkOption {
+            default = 9600;
+            description = ''
+              GPS baud rate
+            '';
+            type = lib.types.int;
+          };
+        };
+
+        map = {
+          flask_host = lib.mkOption {
+            default = "0.0.0.0";
+            description = ''
+              Host to host webserver on
+            '';
+            type = lib.types.str;
+          };
+          flask_port = lib.mkOption {
+            default = 5001;
+            description = ''
+              Port for web server to listen on
+            '';
+            type = lib.types.int;
+          };
+          default_lat = lib.mkOption {
+            default = -34.9;
+            description = ''
+              Default Map Latitude
+            '';
+            type = lib.types.float;
+          };
+          default_lon = lib.mkOption {
+            default = 138.6;
+            description = ''
+              Default Map Longitude
+            '';
+            type = lib.types.float;
+          };
+          default_alt = lib.mkOption {
+            default = 0.0;
+            description = ''
+              Default Map Altitude
+            '';
+            type = lib.types.float;
+          };
+          payload_max_age = lib.mkOption {
+            default = 180;
+            description = ''
+              How long to keep payload data (minutes)
+            '';
+            type = lib.types.int;
+          };
+          thunderforest_api_key = lib.mkOption {
+            default = "none";
+            description = ''
+              ThunderForest API Key
+            '';
+            type = lib.types.str;
+          };
+          stadia_api_key = lib.mkOption {
+            default = "none";
+            description = ''
+              Stadia Maps API Key
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        predictor = {
+          predictor_enabled = lib.mkOption {
+            default = true;
+            description = ''
+              Enable Predictor
+            '';
+            type = lib.types.bool;
+          };
+          default_burst = lib.mkOption {
+            default = 30000;
+            description = ''
+              Default burst
+            '';
+            type = lib.types.int;
+          };
+          default_descent_rate = lib.mkOption {
+            default = 5.0;
+            description = ''
+              Default descent rate
+            '';
+            type = lib.types.float;
+          };
+          ascent_rate_averaging = lib.mkOption {
+            default = 10;
+            description = ''
+              Ascent rate averaging
+            '';
+            type = lib.types.int;
+          };
+          offline_predictions = lib.mkOption {
+            default = false;
+            description = ''
+              Use offline predictions
+            '';
+            type = lib.types.bool;
+          };
+          pred_binary = lib.mkOption {
+            default = "./pred";
+            description = ''
+              Predictory Binary Location
+            '';
+            type = lib.types.str;
+          };
+          gfs_directory = lib.mkOption {
+            default = "./gfs/";
+            description = ''
+              Directory containing GFS model data
+            '';
+            type = lib.types.str;
+          };
+          model_download = lib.mkOption {
+            default = "none";
+            description = ''
+              Wind Model Download Command
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        offline_maps = {
+          tile_server_enabled = lib.mkOption {
+            default = false;
+            description = ''
+              Enable serving up maps from a directory of map tiles
+            '';
+            type = lib.types.bool;
+          };
+          tile_server_path = lib.mkOption {
+            default = "/home/pi/Maps/";
+            description = ''
+              Path to map tiles
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        habitat = {
+          habitat_upload_enabled = lib.mkOption {
+            default = false;
+            description = ''
+              Enable uploading of chase-car position to SondeHub / SondeHub-Amateur
+            '';
+            type = lib.types.bool;
+          };
+          habitat_call = lib.mkOption {
+            default = "N0CALL";
+            description = ''
+              Callsign to use when uploading
+            '';
+            type = lib.types.str;
+          };
+          habitat_update_rate = lib.mkOption {
+            default = 30;
+            description = ''
+              Attempt to upload position to SondeHub every x seconds
+            '';
+            type = lib.types.int;
+          };
+        };
+
+        range_rings = {
+          range_rings_enabled = lib.mkOption {
+            default = false;
+            description = ''
+              Enable Range Rings
+            '';
+            type = lib.types.bool;
+          };
+          range_ring_quantity = lib.mkOption {
+            default = 5;
+            description = ''
+              Number of range rings to display
+            '';
+            type = lib.types.int;
+          };
+          range_ring_spacing = lib.mkOption {
+            default = 1000;
+            description = ''
+              Spacing between rings, in metres
+            '';
+            type = lib.types.int;
+          };
+          range_ring_weight = lib.mkOption {
+            default = 1.5;
+            description = ''
+              Weight of the ring, in pixels
+            '';
+            type = lib.types.float;
+          };
+          range_ring_color = lib.mkOption {
+            default = "red";
+            description = ''
+              Color of the range rings
+            '';
+            type = lib.types.str;
+          };
+          range_ring_custom_color = lib.mkOption {
+            default = "#FF0000";
+            description = ''
+              Custom range ring color, in hexadecimal #RRGGBB
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        speedo = {
+          chase_car_speed = lib.mkOption {
+            default = true;
+            description = ''
+              Display the chase car speed at the bottom left of the display
+            '';
+            type = lib.types.bool;
+          };
+        };
+
+        bearings = {
+          max_bearings = lib.mkOption {
+            default = 300;
+            description = ''
+              Number of bearings to store
+            '';
+            type = lib.types.int;
+          };
+          max_bearing_age = lib.mkOption {
+            default = 10;
+            description = ''
+              Maximum age of bearings, in _minutes_
+            '';
+            type = lib.types.int;
+          };
+          car_speed_gate = lib.mkOption {
+            default = 10;
+            description = ''
+              Car heading speed gate
+            '';
+            type = lib.types.int;
+          };
+          turn_rate_threshold = lib.mkOption {
+            default = 4.0;
+            description = ''
+              Turn rate threshold
+            '';
+            type = lib.types.float;
+          };
+          bearing_length = lib.mkOption {
+            default = 10;
+            description = ''
+              Bearing length in km
+            '';
+            type = lib.types.int;
+          };
+          bearing_weight = lib.mkOption {
+            default = 1.0;
+            description = ''
+              Weight of the bearing lines, in pixels
+            '';
+            type = lib.types.float;
+          };
+          bearing_color = lib.mkOption {
+            default = "red";
+            description = ''
+              Color of the bearings
+            '';
+            type = lib.types.str;
+          };
+          bearing_custom_color = lib.mkOption {
+            default = "#FF0000";
+            description = ''
+              Custom bearing color, in hexadecimal #RRGGBB
+            '';
+            type = lib.types.str;
+          };
+        };
+
+        units = {
+          unitselection = lib.mkOption {
+            default = "metric";
+            description = ''
+              unitselection allows choice of metric
+            '';
+            type = lib.types.str;
+          };
+          switch_miles_feet = lib.mkOption {
+            default = 400;
+            description = ''
+              This is the threshold for switching from miles to feet, set in metres.
+            '';
+            type = lib.types.int;
+          };
+        };
+
+        history = {
+          reload_last_position = lib.mkOption {
+            default = false;
+            description = ''
+              Enable load of last position from log files
+            '';
+            type = lib.types.bool;
+          };
+        };
+      };
+
+      openPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open firewall ports for chasemapper";
+      };
+
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.chasemapper = {
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+
+        DynamicUser = true;
+        ExecStart = "${lib.getExe cfg.package} --nolog -c ${chaseCfg}";
+      };
+
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      description = "Chasemapper";
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openPorts [
+      cfg.settings.map.flask_port
+    ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 824ae2f0a46f..4fac63c164a8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -297,6 +297,7 @@ in
   cfssl = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix { };
   cgit = runTest ./cgit.nix;
   charliecloud = handleTest ./charliecloud.nix { };
+  chasemapper = runTest ./chasemapper.nix;
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
   chrony = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix { };
diff --git a/nixos/tests/chasemapper.nix b/nixos/tests/chasemapper.nix
new file mode 100644
index 000000000000..0e753503adc4
--- /dev/null
+++ b/nixos/tests/chasemapper.nix
@@ -0,0 +1,19 @@
+{ lib, ... }:
+
+{
+  name = "chasemapper";
+  meta.maintainers = with lib.maintainers; [ scd31 ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.chasemapper.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("chasemapper.service")
+    machine.wait_for_open_port(5001)
+    machine.succeed("curl --fail http://localhost:5001")
+  '';
+
+}
diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
index 7874097a1c9c..d9511aa86c24 100644
--- a/pkgs/by-name/ch/chasemapper/package.nix
+++ b/pkgs/by-name/ch/chasemapper/package.nix
@@ -1,27 +1,64 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  python3
+  python3,
+  bash,
 }:
-
-python3.pkgs.buildPythonPackage rec {
+let
+  customPython = python3.withPackages (
+    ps: with ps; [
+      eccodes
+      cusfpredict
+      flask
+      flask-socketio
+      lxml
+      numpy
+      python-dateutil
+      pytz
+      requests
+      pyserial
+      simple-websocket
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "chasemapper";
   version = "1.5.3";
 
-  src = fetchFromGithub {
+  src = fetchFromGitHub {
     owner = "projecthorus";
     repo = "chasemapper";
-    rev = "v${version}";
-    hash = "";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KamXFMwozCQnH4zQRqsxq28Jr1NEjDL/Jimy/XEP0Bs=";
   };
 
-  vendorHash = "";
+  postPatch = ''
+    substituteInPlace horusmapper.py \
+      --replace-fail '#!/usr/bin/env python2.7' '#!${customPython}/bin/python3'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r chasemapper $out/
+    cp -r static $out/
+    cp -r templates $out/
+    install horusmapper.py $out/
+    echo "#!${bash}/bin/bash" > $out/bin/chasemapper
+    echo $out/horusmapper.py '"$@"' >> $out/bin/chasemapper
+    chmod +x $out/bin/chasemapper
+
+    runHook postInstall
+  '';
 
   meta = {
     description = "Browser-based HAB chase map";
     homepage = "https://github.com/projecthorus/chasemapper";
-    license = lib.licenses.gpl3;
+    changelog = "https://github.com/projecthorus/chasemapper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
     mainProgram = "chasemapper";
     maintainers = with lib.maintainers; [ scd31 ];
   };
-}
+})
