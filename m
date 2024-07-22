From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 14:00:58 +0000
Message-ID: <329121.c2243040797@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#issuecomment-2243040797
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that works.

```
music-assistant/mass> Executing pytestCheckPhase
music-assistant/mass> ============================= test session starts ==============================
music-assistant/mass> platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
music-assistant/mass> rootdir: /build/source
music-assistant/mass> configfile: pyproject.toml
music-assistant/mass> plugins: homeassistant-custom-component-0.13.147, anyio-4.3.0, asyncio-0.23.6, socket-0.7.0, requests-mock-1.12.1, syrupy-4.6.1
music-assistant/mass> asyncio: mode=Mode.AUTO
music-assistant/mass> collected 7 items                                                              
music-assistant/mass> 
music-assistant/mass> tests/test_config_flow.py .......                                        [100%]
music-assistant/mass> 
music-assistant/mass> ============================== 7 passed in 0.78s ===============================
```

```patch
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 615ab3dcedf5..fc95fc2fd99e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -456,6 +456,8 @@ let
       home-assistant-frontend = self.callPackage ./frontend.nix { };
       home-assistant-intents = self.callPackage ./intents.nix { };
 
+      home-assistant = self.toPythonModule home-assistant;
+
       pytest-homeassistant-custom-component = self.callPackage ./pytest-homeassistant-custom-component.nix { };
     })
   ];
diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index 1dd5dfaf8850..ad23609dfead 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -7,7 +7,9 @@
   aiohttp,
   bcrypt,
   freezegun,
+  home-assistant,
   pytest,
+  pytest-asyncio,
   pytest-socket,
   requests-mock,
   sqlalchemy,
@@ -37,7 +39,9 @@ buildPythonPackage rec {
     aiohttp
     bcrypt
     freezegun
+    home-assistant
     pytest
+    pytest-asyncio
     pytest-socket
     requests-mock
     sqlalchemy
