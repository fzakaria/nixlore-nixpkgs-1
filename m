From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant component openweathermap fails to set up
Date: Fri, 19 Apr 2024 06:55:43 +0000
Message-ID: <305243.c2065878131@nixpkgs.nixlore.dev>
In-Reply-To: <305243@nixpkgs.nixlore.dev>
References: <305243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305243#issuecomment-2065878131
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR (MainThread) [homeassistant.setup] Setup failed for 'openweathermap': Unable to import component: No module named 'pkg_resources'
Traceback (most recent call last):
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 979, in async_get_component
    comp = await self.hass.async_add_import_executor_job(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/concurrent/futures/thread.py", line 58, in run
    result = self.fn(*self.args, **self.kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1037, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/components/openweathermap/__init__.py", line 8, in <module>
    from pyowm import OWM
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/__init__.py", line 4, in <module>
    from pyowm.owm import OWM
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/owm.py", line 14, in <module>
    from pyowm.commons import cityidregistry
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/commons/cityidregistry.py", line 7, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/setup.py", line 316, in _async_setup_component
    component = await integration.async_get_component()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 997, in async_get_component
    self._component_future.result()
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 989, in async_get_component
    comp = self._get_component()
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/loader.py", line 1037, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/6kmbyl9xs5li5dgwwqrr7v17xrh6vlcp-homeassistant-2024.4.1/lib/python3.12/site-packages/homeassistant/components/openweathermap/__init__.py", line 8, in <module>
    from pyowm import OWM
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/__init__.py", line 4, in <module>
    from pyowm.owm import OWM
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/owm.py", line 14, in <module>
    from pyowm.commons import cityidregistry
  File "/nix/store/y89lfwgaggx4xbq25v62bq0h622nfcbm-python3.12-pyowm-3.3.0/lib/python3.12/site-packages/pyowm/commons/cityidregistry.py", line 7, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
```
