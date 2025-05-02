From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] home-assistant-custom-components.frigate: 5.8.0 -> 5.9.2
Date: Fri, 02 May 2025 15:57:17 +0000
Message-ID: <403659.patch.a07924d1bf60@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/a07924d1bf60008334f5c47f489f7e7e88165b3f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.9.0
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.9.1
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.9.2
---
 .../custom-components/frigate/package.nix           | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index da3a78d9d1ed..c32451dfa188 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "blakeblackshear";
   domain = "frigate";
-  version = "5.8.0";
+  version = "5.9.2";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
     tag = "v${version}";
-    hash = "sha256-sQgi3F44eT/iL3cE9YuKyjJmE4nZM+OcwirUyl3maGo=";
+    hash = "sha256-XVHw9AjngzbMnzRPJ/VL1Hy0gG3q+rV4Gfh8K7pIW6M=";
   };
 
   dependencies = [ hass-web-proxy-lib ];
@@ -41,12 +41,9 @@ buildHomeAssistantComponent rec {
     ++ (homeassistant.getPackages "mqtt" homeassistant.python.pkgs)
     ++ (homeassistant.getPackages "stream" homeassistant.python.pkgs);
 
-  disabledTests = [
-    # uses deprecated and removed constants
-    # https://github.com/blakeblackshear/frigate-hass-integration/issues/860
-    "test_duplicate"
-    "test_options_advanced"
-    "test_options"
+  disabledTestPaths = [
+    # https://github.com/blakeblackshear/frigate-hass-integration/issues/907
+    "tests/test_media_source.py"
   ];
 
   meta = with lib; {
