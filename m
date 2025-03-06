From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] home-assistant-custom-components.frigate: 5.4.0 -> 5.8.0
Date: Thu, 06 Mar 2025 03:41:52 +0000
Message-ID: <387487.patch.ff5268a8298d@nixpkgs.nixlore.dev>
In-Reply-To: <387487@nixpkgs.nixlore.dev>
References: <387487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387487/commits/ff5268a8298d6a07687f75784b1db96ed325c338
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.4.1
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.5.0
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.5.1
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.6.0
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.7.0
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.8.0
---
 .../custom-components/frigate/package.nix     | 40 ++++++++++++++++---
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index 11a7d1fcd93a..ddd69f9f4df7 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -2,25 +2,55 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
-  pytz,
+
+  # dependencies
+  hass-web-proxy-lib,
+
+  # tests
+  homeassistant,
+  pytest-aiohttp,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytest-timeout,
+  pytestCheckHook,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "blakeblackshear";
   domain = "frigate";
-  version = "5.4.0";
+  version = "5.8.0";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
-    rev = "v${version}";
-    hash = "sha256-V2Y+xUAA/Lu7u82WUlUI5CFi9SGWe6ocVQtlXeVg2ZA=";
+    tag = "v${version}";
+    hash = "sha256-sQgi3F44eT/iL3cE9YuKyjJmE4nZM+OcwirUyl3maGo=";
   };
 
-  dependencies = [ pytz ];
+  dependencies = [ hass-web-proxy-lib ];
 
   dontBuild = true;
 
+  nativeCheckInputs =
+    [
+      homeassistant
+      pytest-aiohttp
+      pytest-cov-stub
+      pytest-homeassistant-custom-component
+      pytest-timeout
+      pytestCheckHook
+    ]
+    ++ (homeassistant.getPackages "mqtt" homeassistant.python.pkgs)
+    ++ (homeassistant.getPackages "stream" homeassistant.python.pkgs);
+
+  disabledTests = [
+    # uses deprecated and removed constants
+    # https://github.com/blakeblackshear/frigate-hass-integration/issues/860
+    "test_duplicate"
+    "test_options_advanced"
+    "test_options"
+  ];
+
   meta = with lib; {
     description = "Provides Home Assistant integration to interface with a separately running Frigate service";
     homepage = "https://github.com/blakeblackshear/frigate-hass-integration";
