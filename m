From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Fri, 26 Sep 2025 17:26:34 +0000
Message-ID: <356878.c3339751472@nixpkgs.nixlore.dev>
In-Reply-To: <356878@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#issuecomment-3339751472
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding all those dependencies, still broken:
```
Traceback (most recent call last):
  File "/nix/store/14l51qx5yip5dlzp41xaavisz59z25yg-onthespot-1.1.2/bin/..onthespot-cli-wrapped-wrapped", line 6, in <module>
    from onthespot.cli import main
  File "/nix/store/14l51qx5yip5dlzp41xaavisz59z25yg-onthespot-1.1.2/lib/python3.12/site-packages/onthespot/cli.py", line 12, in <module>
    from .accounts import FillAccountPool, get_account_token
  File "/nix/store/14l51qx5yip5dlzp41xaavisz59z25yg-onthespot-1.1.2/lib/python3.12/site-packages/onthespot/accounts.py", line 3, in <module>
    from .api.apple_music import apple_music_login_user, apple_music_get_token
  File "/nix/store/14l51qx5yip5dlzp41xaavisz59z25yg-onthespot-1.1.2/lib/python3.12/site-packages/onthespot/api/apple_music.py", line 9, in <module>
    from pywidevine import PSSH, Cdm, Device
  File "/nix/store/3693d8x3pfmgr8g2my7xwy7xqvh05s5y-python3.12-pywidevine-1.8.0/lib/python3.12/site-packages/pywidevine/__init__.py", line 1, in <module>
    from .cdm import *
  File "/nix/store/3693d8x3pfmgr8g2my7xwy7xqvh05s5y-python3.12-pywidevine-1.8.0/lib/python3.12/site-packages/pywidevine/cdm.py", line 21, in <module>
    from pywidevine.device import Device, DeviceTypes
  File "/nix/store/3693d8x3pfmgr8g2my7xwy7xqvh05s5y-python3.12-pywidevine-1.8.0/lib/python3.12/site-packages/pywidevine/device.py", line 25, in <module>
    class _Structures:
  File "/nix/store/3693d8x3pfmgr8g2my7xwy7xqvh05s5y-python3.12-pywidevine-1.8.0/lib/python3.12/site-packages/pywidevine/device.py", line 36, in _Structures
    "version" / Const(Int8ub, 2),
                ^^^^^^^^^^^^^^^^
  File "/nix/store/8fal0zpgxky1pi546ygyryy2wgqnmcfb-python3.12-construct-2.10.70/lib/python3.12/site-packages/construct/core.py", line 2838, in __init__
    super().__init__(subcon)
  File "/nix/store/8fal0zpgxky1pi546ygyryy2wgqnmcfb-python3.12-construct-2.10.70/lib/python3.12/site-packages/construct/core.py", line 792, in __init__
    raise TypeError("subcon should be a Construct field")
TypeError: subcon should be a Construct field
```
I think we should drop this. It's relying on broken dependencies.
