From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] home-assistant-custom-components.frigate: disable more tests
Date: Wed, 11 Jun 2025 19:39:44 +0000
Message-ID: <415930.patch.b0e0211c614b@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/b0e0211c614b6f09115361181e56bc394063817e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2026.6.0 the frontend_stream_type was removed, but that looks like
it was only used in tests.
---
 .../home-assistant/custom-components/frigate/package.nix  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index c32451dfa188..a897f1a0c15c 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -41,6 +41,14 @@ buildHomeAssistantComponent rec {
     ++ (homeassistant.getPackages "mqtt" homeassistant.python.pkgs)
     ++ (homeassistant.getPackages "stream" homeassistant.python.pkgs);
 
+  disabledTests = [
+    # https://github.com/blakeblackshear/frigate-hass-integration/issues/922
+    "test_frigate_camera_setup"
+    "test_frigate_camera_setup_birdseye"
+    "test_frigate_camera_setup_webrtc"
+    "test_frigate_camera_setup_birdseye_webrtc"
+  ];
+
   disabledTestPaths = [
     # https://github.com/blakeblackshear/frigate-hass-integration/issues/907
     "tests/test_media_source.py"
