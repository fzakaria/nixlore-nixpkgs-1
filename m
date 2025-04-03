From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] home-assistant: 2025.3.4 -> 2025.4.0
Date: Thu, 03 Apr 2025 21:35:12 +0000
Message-ID: <395862.patch.6696b3072adc@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/6696b3072adc00c7f4f118468802da6f23926e71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.home-assistant.io/blog/2025/04/02/release-20254
---
 .../home-assistant/component-packages.nix     | 43 ++++++++--
 pkgs/servers/home-assistant/default.nix       | 82 ++++++-------------
 2 files changed, 64 insertions(+), 61 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 8657939c1955..385d2e332192 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2025.3.4";
+  version = "2025.4.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -682,6 +682,10 @@
       ps: with ps; [
         bond-async
       ];
+    "bosch_alarm" =
+      ps: with ps; [
+        bosch-alarm-mode2
+      ];
     "bosch_shc" =
       ps: with ps; [
         boschshcpy
@@ -1802,6 +1806,9 @@
     "foursquare" =
       ps: with ps; [
       ];
+    "frankever" =
+      ps: with ps; [
+      ];
     "free_mobile" =
       ps: with ps; [
       ]; # missing inputs: freesms
@@ -2265,18 +2272,21 @@
     "homeassistant_green" =
       ps: with ps; [
         aiohasupervisor
+        ha-silabs-firmware-client
         psutil-home-assistant
         universal-silabs-flasher
       ];
     "homeassistant_hardware" =
       ps: with ps; [
         aiohasupervisor
+        ha-silabs-firmware-client
         universal-silabs-flasher
       ];
     "homeassistant_sky_connect" =
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ha-silabs-firmware-client
         psutil-home-assistant
         pyserial
         universal-silabs-flasher
@@ -2284,6 +2294,7 @@
     "homeassistant_yellow" =
       ps: with ps; [
         aiohasupervisor
+        ha-silabs-firmware-client
         psutil-home-assistant
         universal-silabs-flasher
       ];
@@ -2769,9 +2780,12 @@
         jellyfin-apiclient-python
       ];
     "jewish_calendar" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
         hdate
-      ];
+      ]
+      ++ hdate.optional-dependencies.astral;
     "joaoapps_join" =
       ps: with ps; [
       ]; # missing inputs: python-join-api
@@ -3136,6 +3150,9 @@
       ps: with ps; [
         linear-garage-door
       ];
+    "linkedgo" =
+      ps: with ps; [
+      ];
     "linkplay" =
       ps: with ps; [
         python-linkplay
@@ -3941,6 +3958,9 @@
       ps: with ps; [
         oemthermostat
       ];
+    "ogemray" =
+      ps: with ps; [
+      ];
     "ohmconnect" =
       ps: with ps; [
         defusedxml
@@ -4118,6 +4138,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ha-silabs-firmware-client
         ifaddr
         pillow
         psutil-home-assistant
@@ -4411,6 +4432,10 @@
     "psoklahoma" =
       ps: with ps; [
       ];
+    "pterodactyl" =
+      ps: with ps; [
+        py-dactyl
+      ];
     "pulseaudio_loopback" =
       ps: with ps; [
         pulsectl
@@ -4672,6 +4697,10 @@
     "remote" =
       ps: with ps; [
       ];
+    "remote_calendar" =
+      ps: with ps; [
+        ical
+      ];
     "remote_rpi_gpio" =
       ps: with ps; [
         gpiozero
@@ -5435,7 +5464,6 @@
       ];
     "sunweg" =
       ps: with ps; [
-        sunweg
       ];
     "supervisord" =
       ps: with ps; [
@@ -6505,8 +6533,7 @@
       ];
     "zengge" =
       ps: with ps; [
-        bluepy
-      ]; # missing inputs: zengge
+      ];
     "zeroconf" =
       ps: with ps; [
         ifaddr
@@ -6528,6 +6555,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ha-silabs-firmware-client
         pillow
         pyserial
         universal-silabs-flasher
@@ -6659,6 +6687,7 @@
     "bluetooth_le_tracker"
     "bmw_connected_drive"
     "bond"
+    "bosch_alarm"
     "bosch_shc"
     "braviatv"
     "bring"
@@ -7178,6 +7207,7 @@
     "prosegur"
     "proximity"
     "prusalink"
+    "pterodactyl"
     "pure_energie"
     "purpleair"
     "push"
@@ -7213,6 +7243,7 @@
     "reddit"
     "refoss"
     "remote"
+    "remote_calendar"
     "renault"
     "renson"
     "reolink"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 35bdea4e4cac..2fbe3c41c182 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -129,12 +129,12 @@ let
       });
 
       google-genai = super.google-genai.overridePythonAttrs (old: rec {
-        version = "1.1.0";
+        version = "1.7.0";
         src = fetchFromGitHub {
           owner = "googleapis";
           repo = "python-genai";
           tag = "v${version}";
-          hash = "sha256-CszKr2dvo0dLMAD/FZHSosCczeAFDD0xxKysGNv4RxM=";
+          hash = "sha256-vmrFPE7H9s9varrP0s6WK4opoU1hREH7rVVjrKiXY5E=";
         };
       });
 
@@ -283,28 +283,6 @@ let
         };
       });
 
-      pyopenweathermap = super.pyopenweathermap.overridePythonAttrs (old: rec {
-        version = "0.2.1";
-        src = fetchFromGitHub {
-          owner = "freekode";
-          repo = "pyopenweathermap";
-          tag = "v${version}";
-          hash = "sha256-UcnELAJf0Ltf0xJOlyzsHb4HQGSBTJ+/mOZ/XSTkA0w=";
-        };
-      });
-
-      pyrail = super.pyrail.overridePythonAttrs (rec {
-        version = "0.0.3";
-        src = fetchPypi {
-          pname = "pyrail";
-          inherit version;
-          hash = "sha256-XxcVcRXMjYAKevANAqNJkGDUWfxDaLqgCL6XL9Lhsf4=";
-        };
-        env.CI_JOB_ID = version;
-        build-system = [ self.setuptools ];
-        dependencies = [ self.requests ];
-      });
-
       # snmp component does not support pysnmp 7.0+
       pysnmp = super.pysnmp.overridePythonAttrs (oldAttrs: rec {
         version = "6.2.6";
@@ -375,6 +353,16 @@ let
         };
       });
 
+      wolf-comm = super.wolf-comm.overridePythonAttrs (rec {
+        version = "0.0.23";
+        src = fetchFromGitHub {
+          owner = "janrothkegel";
+          repo = "wolf-comm";
+          tag = version;
+          hash = "sha256-LpehooW3vmohiyMwOQTFNLiNCsaLKelWQxQk8bl+y1k=";
+        };
+      });
+
       # internal python packages only consumed by home-assistant itself
       hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
       home-assistant-frontend = self.callPackage ./frontend.nix { };
@@ -405,7 +393,7 @@ let
   extraBuildInputs = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2025.3.4";
+  hassVersion = "2025.4.0";
 
 in
 python.pkgs.buildPythonApplication rec {
@@ -426,47 +414,20 @@ python.pkgs.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-g1t9xAjrSSePyAloTQ2qwxAGEXJUTWX2zIZmAvlGGa8=";
+    hash = "sha256-AEJQueoHLp6xRFYVQ9cwSMFvlgwrMGJ1JUMnosk2qHg=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-MIh8FMTKZVEZ/zC+Av8fykTpz9kkXgZZfnsuOZbgP0M=";
+    hash = "sha256-wflwLkqTXaBh1flSVNJcA5KChipRCzZD7nb7VaK2EPM=";
   };
 
   build-system = with python.pkgs; [
     setuptools
   ];
 
-  pythonRelaxDeps = [
-    "aiohttp"
-    "aiozoneinfo"
-    "attrs"
-    "bcrypt"
-    "ciso8601"
-    "cryptography"
-    "fnv-hash-fast"
-    "hass-nabucasa"
-    "httpx"
-    "jinja2"
-    "orjson"
-    "pillow"
-    "propcache"
-    "pyjwt"
-    "pyopenssl"
-    "pyyaml"
-    "requests"
-    "securetar"
-    "sqlalchemy"
-    "typing-extensions"
-    "ulid-transform"
-    "urllib3"
-    "uv"
-    "voluptuous-openapi"
-    "yarl"
-    "zeroconf"
-  ];
+  pythonRelaxDeps = true;
 
   # extract translations from pypi sdist
   prePatch = ''
@@ -499,6 +460,7 @@ python.pkgs.buildPythonApplication rec {
     aiohttp-cors
     aiohttp-fast-zlib
     aiozoneinfo
+    annotatedyaml
     astral
     async-interrupt
     atomicwrites-homeassistant
@@ -511,20 +473,28 @@ python.pkgs.buildPythonApplication rec {
     cronsim
     cryptography
     fnv-hash-fast
+    ha-ffmpeg
     hass-nabucasa
+    hassil
     home-assistant-bluetooth
+    home-assistant-intents
     httpx
     ifaddr
     jinja2
     lru-dict
+    mutagen
+    numpy
     orjson
     packaging
     pillow
     propcache
     psutil-home-assistant
     pyjwt
+    pymicro-vad
     pyopenssl
+    pyspeex-noise
     python-slugify
+    pyturbojpeg
     pyyaml
     requests
     securetar
@@ -538,7 +508,9 @@ python.pkgs.buildPythonApplication rec {
     voluptuous
     voluptuous-openapi
     voluptuous-serialize
+    webrtc-models
     yarl
+    zeroconf
     # REQUIREMENTS in homeassistant/auth/mfa_modules/totp.py and homeassistant/auth/mfa_modules/notify.py
     pyotp
     pyqrcode
