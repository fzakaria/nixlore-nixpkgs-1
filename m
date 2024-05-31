From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin pymelcloud at 2.5.9
Date: Fri, 31 May 2024 10:05:13 +0000
Message-ID: <316101.c2141688225@nixpkgs.nixlore.dev>
In-Reply-To: <316101@nixpkgs.nixlore.dev>
References: <316101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316101#issuecomment-2141688225
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt OK, I can try to do it.

Here is error:
```
2024-05-08 13:14:25.471 ERROR (ImportExecutor_0) [homeassistant.loader] Unexpected exception importing platform homeassistant.components.melcloud.climate
Traceback (most recent call last):
  File "/nix/store/1fn0z68gqw89wn8ys19a01sbgdqrsxi1-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1232, in _load_platform
    cache[full_name] = self._import_platform(platform_name)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1fn0z68gqw89wn8ys19a01sbgdqrsxi1-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1264, in _import_platform
    return importlib.import_module(f"{self.pkg_path}.{platform_name}")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/1fn0z68gqw89wn8ys19a01sbgdqrsxi1-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/components/melcloud/climate.py", line 60, in <module>
    atw.ZONE_OPERATION_MODE_HEAT: HVACMode.HEAT,
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'pymelcloud.atw_device' has no attribute 'ZONE_OPERATION_MODE_HEAT'. Did you mean: 'ZONE_OPERATION_MODE_CURVE'?
```
