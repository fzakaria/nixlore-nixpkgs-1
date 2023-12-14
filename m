From: "rbozan" <rbozan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-osc: refactor
Date: Thu, 14 Dec 2023 09:22:27 +0000
Message-ID: <272540.c1855475733@nixpkgs.nixlore.dev>
In-Reply-To: <272540@nixpkgs.nixlore.dev>
References: <272540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272540#issuecomment-1855475733
X-GitHub-Login: rbozan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the reason that I'm getting the following error if I run LedFX on unstable or 23.11?
```
❯ ledfx
Loading configuration file: /home/rbozan/.ledfx/config.json
Started webinterface at http://localhost:8888
[ERROR   ] ledfx.core                     : Exception in core event loop: Task exception was never retrieved
Traceback (most recent call last):
  File "/nix/store/zlzbmrsilglbrzm2p4cyx8gm9ncwfl06-python3.11-ledfx-2.0.80/lib/python3.11/site-packages/ledfx/core.py", line 233, in async_start
    self.devices = Devices(self)
                   ^^^^^^^^^^^^^
  File "/nix/store/zlzbmrsilglbrzm2p4cyx8gm9ncwfl06-python3.11-ledfx-2.0.80/lib/python3.11/site-packages/ledfx/devices/__init__.py", line 581, in __init__
    super().__init__(ledfx, Device, self.PACKAGE_NAME)
  File "/nix/store/zlzbmrsilglbrzm2p4cyx8gm9ncwfl06-python3.11-ledfx-2.0.80/lib/python3.11/site-packages/ledfx/utils.py", line 809, in __init__
    self.import_registry(package)
  File "/nix/store/zlzbmrsilglbrzm2p4cyx8gm9ncwfl06-python3.11-ledfx-2.0.80/lib/python3.11/site-packages/ledfx/utils.py", line 850, in import_registry
    importlib.import_module(name)
  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/zlzbmrsilglbrzm2p4cyx8gm9ncwfl06-python3.11-ledfx-2.0.80/lib/python3.11/site-packages/ledfx/devices/osc.py", line 5, in <module>
    from pythonosc.osc_message_builder import OscMessageBuilder
ModuleNotFoundError: No module named 'pythonosc'
```
