From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] home-assistant-custom-components.mass: drop
Date: Tue, 21 Jan 2025 00:10:23 +0000
Message-ID: <375408.patch.68a6aa91dfae@nixpkgs.nixlore.dev>
In-Reply-To: <375408@nixpkgs.nixlore.dev>
References: <375408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375408/commits/68a6aa91dfae30516c892c39126b7406614b98a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has become an integrated component.
---
 .../custom-components/mass/package.nix        | 47 -------------------
 1 file changed, 47 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/mass/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mass/package.nix b/pkgs/servers/home-assistant/custom-components/mass/package.nix
deleted file mode 100644
index eb9e6de01750..000000000000
--- a/pkgs/servers/home-assistant/custom-components/mass/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  async-timeout,
-  music-assistant-client,
-  pytestCheckHook,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytest-homeassistant-custom-component,
-  zeroconf,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "music-assistant";
-  domain = "mass";
-  version = "2024.12.1";
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "hass-music-assistant";
-    rev = version;
-    hash = "sha256-e2e59oG0PeQdq/Vg4ovjxpOQTXrDfQxFVkWZ63QkfRw=";
-  };
-
-  dependencies = [
-    async-timeout
-    music-assistant-client
-  ];
-
-  ignoreVersionRequirement = [ "music-assistant-client" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-cov-stub
-    pytest-homeassistant-custom-component
-    zeroconf
-  ];
-
-  meta = with lib; {
-    description = "Turn your Home Assistant instance into a jukebox, hassle free streaming of your favorite media to Home Assistant media players";
-    homepage = "https://github.com/music-assistant/hass-music-assistant";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
