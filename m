From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.garmin_connect: 0.2.22 -> 0.2.30
Date: Wed, 29 Jan 2025 13:34:47 +0000
Message-ID: <377725.c2621669848@nixpkgs.nixlore.dev>
In-Reply-To: <377725@nixpkgs.nixlore.dev>
References: <377725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377725#issuecomment-2621669848
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we go:
```
Jan 29 12:39:22 home hass[94335]: 2025-01-29 12:39:22.580 ERROR (MainThread) [homeassistant.setup] Setup failed for custom integration 'garmin_connect': Unable to import component: No module named 'garminconnect'
Jan 29 12:39:22 home hass[94335]: Traceback (most recent call last):
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/3mxj2d8pcskhzp421iq24mdf32jzmplp-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/setup.py", line 334, in _async_setup_component
Jan 29 12:39:22 home hass[94335]:     component = await integration.async_get_component()
Jan 29 12:39:22 home hass[94335]:                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/3mxj2d8pcskhzp421iq24mdf32jzmplp-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1031, in async_get_component
Jan 29 12:39:22 home hass[94335]:     self._component_future.result()
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/3mxj2d8pcskhzp421iq24mdf32jzmplp-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1011, in async_get_component
Jan 29 12:39:22 home hass[94335]:     comp = await self.hass.async_add_import_executor_job(
Jan 29 12:39:22 home hass[94335]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/concurrent/futures/thread.py", line 59, in run
Jan 29 12:39:22 home hass[94335]:     result = self.fn(*self.args, **self.kwargs)
Jan 29 12:39:22 home hass[94335]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/3mxj2d8pcskhzp421iq24mdf32jzmplp-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1071, in _get_component
Jan 29 12:39:22 home hass[94335]:     ComponentProtocol, importlib.import_module(self.pkg_path)
Jan 29 12:39:22 home hass[94335]:                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/3mxj2d8pcskhzp421iq24mdf32jzmplp-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/util/loop.py", line 200, in protected_loop_func
Jan 29 12:39:22 home hass[94335]:     return func(*args, **kwargs)
Jan 29 12:39:22 home hass[94335]:            ^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
Jan 29 12:39:22 home hass[94335]:     return _bootstrap._gcd_import(name[level:], package, level)
Jan 29 12:39:22 home hass[94335]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
Jan 29 12:39:22 home hass[94335]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
Jan 29 12:39:22 home hass[94335]:   File "/var/lib/hass/custom_components/garmin_connect/__init__.py", line 8, in <module>
Jan 29 12:39:22 home hass[94335]:     from garminconnect import (
Jan 29 12:39:22 home hass[94335]: ModuleNotFoundError: No module named 'garminconnect'
```
This is running home-manager from stable with garmin_connect from unstable as of ~10 days ago.
