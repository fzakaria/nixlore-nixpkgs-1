From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] home-assistant-custom-components.mass: 2024.9.1 -> 2024.12.1
Date: Tue, 31 Dec 2024 14:09:37 +0000
Message-ID: <369680.patch.a8fa25dd287e@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/a8fa25dd287e54c7a66550443696c4abca6e2434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/hass-music-assistant/compare/2024.9.1...2024.12.1
---
 .../custom-components/mass/package.nix              | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass/package.nix b/pkgs/servers/home-assistant/custom-components/mass/package.nix
index 7ea860769956..eb9e6de01750 100644
--- a/pkgs/servers/home-assistant/custom-components/mass/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass/package.nix
@@ -2,39 +2,40 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  toPythonModule,
   async-timeout,
-  music-assistant,
+  music-assistant-client,
   pytestCheckHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-homeassistant-custom-component,
+  zeroconf,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "music-assistant";
   domain = "mass";
-  version = "2024.9.1";
+  version = "2024.12.1";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "hass-music-assistant";
     rev = version;
-    hash = "sha256-8YZ77SYv8hDsbKUjxPZnuAycLE8RkIbAq3HXk+OyAmM=";
+    hash = "sha256-e2e59oG0PeQdq/Vg4ovjxpOQTXrDfQxFVkWZ63QkfRw=";
   };
 
   dependencies = [
     async-timeout
-    (toPythonModule music-assistant)
+    music-assistant-client
   ];
 
-  dontCheckManifest = true; # expects music-assistant 2.0.6, we have 2.0.7
+  ignoreVersionRequirement = [ "music-assistant-client" ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
     pytest-cov-stub
     pytest-homeassistant-custom-component
+    zeroconf
   ];
 
   meta = with lib; {
