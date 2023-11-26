From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Sun, 26 Nov 2023 14:16:10 +0000
Message-ID: <268729.c1826796286@nixpkgs.nixlore.dev>
In-Reply-To: <268729@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#issuecomment-1826796286
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating nixpkgs to latest, seems `plugp100` is currently broken. Most likely because of module version [mismatch](https://github.com/petretiandrea/plugp100/blob/main/requirements.txt)
Going to have to investigate what is causing the issue
```
Nov 26 23:18:47 nixpro64 hass[15429]: 2023-11-26 23:18:47.171 WARNING (MainThread) [plugp100.api.tapo_client] Default protocol not working, fallback to KLAP ;)
Nov 26 23:18:47 nixpro64 hass[15429]: 2023-11-26 23:18:47.172 ERROR (MainThread) [custom_components.tapo.config_flow] Failed to setup cannot connect
Nov 26 23:18:47 nixpro64 hass[15429]: Traceback (most recent call last):
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/var/lib/hass/custom_components/tapo/config_flow.py", line 215, in _try_setup_api
Nov 26 23:18:47 nixpro64 hass[15429]:     await client.initialize()
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/nix/store/2i3q6974wjrwj1v5phiwdf5dx6r9d09a-python3.11-plugp100-v3.14.0/lib/python3.11/site-packages/plugp100/api/tapo_client.py", line 70, in initialize
Nov 26 23:18:47 nixpro64 hass[15429]:     await self._guess_protocol()
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/nix/store/2i3q6974wjrwj1v5phiwdf5dx6r9d09a-python3.11-plugp100-v3.14.0/lib/python3.11/site-packages/plugp100/api/tapo_client.py", line 254, in _guess_protocol
Nov 26 23:18:47 nixpro64 hass[15429]:     self._protocol = KlapProtocol(
Nov 26 23:18:47 nixpro64 hass[15429]:                      ^^^^^^^^^^^^^
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/nix/store/2i3q6974wjrwj1v5phiwdf5dx6r9d09a-python3.11-plugp100-v3.14.0/lib/python3.11/site-packages/plugp100/protocol/klap_protocol.py", line 44, in __init__
Nov 26 23:18:47 nixpro64 hass[15429]:     self._host = urllib3.get_host(self._base_url)
Nov 26 23:18:47 nixpro64 hass[15429]:                  ^^^^^^^^^^^^^^^^
Nov 26 23:18:47 nixpro64 hass[15429]: AttributeError: module 'urllib3' has no attribute 'get_host'
Nov 26 23:18:47 nixpro64 hass[15429]: The above exception was the direct cause of the following exception:
Nov 26 23:18:47 nixpro64 hass[15429]: Traceback (most recent call last):
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/var/lib/hass/custom_components/tapo/config_flow.py", line 118, in async_step_user
Nov 26 23:18:47 nixpro64 hass[15429]:     tapo_client = await self._try_setup_api(user_input)
Nov 26 23:18:47 nixpro64 hass[15429]:                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Nov 26 23:18:47 nixpro64 hass[15429]:   File "/var/lib/hass/custom_components/tapo/config_flow.py", line 220, in _try_setup_api
Nov 26 23:18:47 nixpro64 hass[15429]:     raise CannotConnect from error
Nov 26 23:18:47 nixpro64 hass[15429]: custom_components.tapo.errors.CannotConnect
```
Or maybe better just pin all dependencies like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix)
