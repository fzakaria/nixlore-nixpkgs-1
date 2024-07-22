From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass: enable tests
Date: Mon, 22 Jul 2024 23:47:27 +0000
Message-ID: <329277.patch.5b2975fb48c4@nixpkgs.nixlore.dev>
In-Reply-To: <329277@nixpkgs.nixlore.dev>
References: <329277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329277/commits/5b2975fb48c4c2efc6bb71e1b509d058b3ebd1ec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/mass/default.nix              | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/mass/default.nix b/pkgs/servers/home-assistant/custom-components/mass/default.nix
index 39059b4c70ff..08382d024f8e 100644
--- a/pkgs/servers/home-assistant/custom-components/mass/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass/default.nix
@@ -4,6 +4,9 @@
 , toPythonModule
 , async-timeout
 , music-assistant
+, pytestCheckHook
+, pytest-asyncio
+, pytest-homeassistant-custom-component
 }:
 
 buildHomeAssistantComponent rec {
@@ -18,6 +21,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-Wvc+vUYkUJmS4U34Sh/sDCVXmQA0AtEqIT8MNXd++3M=";
   };
 
+  postPatch = ''
+    sed -i "s/--cov//" pyproject.toml
+  '';
+
   dependencies = [
     async-timeout
     (toPythonModule music-assistant)
@@ -25,6 +32,12 @@ buildHomeAssistantComponent rec {
 
   dontCheckManifest = true; # expects music-assistant 2.0.6, we have 2.0.7
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-homeassistant-custom-component
+  ];
+
   meta = with lib; {
     description = "Turn your Home Assistant instance into a jukebox, hassle free streaming of your favorite media to Home Assistant media players";
     homepage = "https://github.com/music-assistant/hass-music-assistant";
