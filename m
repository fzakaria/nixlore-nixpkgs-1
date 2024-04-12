From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] protonvpn-gui: 4.1.10 -> 4.3.0
Date: Fri, 12 Apr 2024 02:20:02 +0000
Message-ID: <302011.c2050847904@nixpkgs.nixlore.dev>
In-Reply-To: <302011@nixpkgs.nixlore.dev>
References: <302011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2050847904
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raspher `protonvpn-gui` relies on `buildPythonApplication` to get built. I am not sure how you can determine the Python version to run against. `bcrypt` is already added to `proton-core`, and the logs you sent are pointing to a `bcrypt` issue:
```
  File "/nix/store/3k05g5pp4gykk5lbx7i06i5nh5gfma4p-python3.12-proton-core-0.1.16/lib/python3.12/site-packages/proton/session/srp/_pysrp.py", line 34, in <module>
    from .util import (PM_VERSION, SRP_LEN_BYTES, SALT_LEN_BYTES, bytes_to_long, custom_hash,
  File "/nix/store/3k05g5pp4gykk5lbx7i06i5nh5gfma4p-python3.12-proton-core-0.1.16/lib/python3.12/site-packages/proton/session/srp/util.py", line 20, in <module>
    import bcrypt
-->  File "/nix/store/d7dgkybk90jm33gnrrcg62026800ms52-python3.12-bcrypt-4.1.2/lib/python3.12/site-packages/bcrypt/__init__.py", line 13, in <module>
    from ._bcrypt import (
ModuleNotFoundError: No module named 'bcrypt._bcrypt'
```
What if you unset `PYTHONPATH`? This issue looks similar to [this](https://github.com/Mic92/nixpkgs-review/issues/262).
