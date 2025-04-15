From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tuya-vacuum: init at 0.1.9
Date: Tue, 15 Apr 2025 19:20:48 +0000
Message-ID: <394045.c2807247987@nixpkgs.nixlore.dev>
In-Reply-To: <394045@nixpkgs.nixlore.dev>
References: <394045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394045#issuecomment-2807247987
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this just an issue with nixpkgs-review shell or does this also happen for you?

All i did was run python3 interactive shell, and punched in `from tuya_vacuum import TuyaVacuum`.
Could be that the C stuff from Numpy needs some special setup that doesnt work in a shell like this, but i just wanna make sure.
```
Original error was: No module named 'numpy._core._multiarray_umath'


The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/f3rl6acmpz7w4rhv0ic0n588zw57mcw2-python3.13-tuya-vacuum-0.1.9/lib/python3.13/site-packages/tuya_vacuum/__init__.py", line 3, in <module>
    from .map import Map
  File "/nix/store/f3rl6acmpz7w4rhv0ic0n588zw57mcw2-python3.13-tuya-vacuum-0.1.9/lib/python3.13/site-packages/tuya_vacuum/map/__init__.py", line 3, in <module>
    from .layout import Layout
  File "/nix/store/f3rl6acmpz7w4rhv0ic0n588zw57mcw2-python3.13-tuya-vacuum-0.1.9/lib/python3.13/site-packages/tuya_vacuum/map/layout.py", line 6, in <module>
    import numpy as np
  File "/nix/store/7krvqbjqra9d9mciv65a4viz0y3ibqll-python3.13-numpy-2.2.4/lib/python3.13/site-packages/numpy/__init__.py", line 119, in <module>
    raise ImportError(msg) from e
ImportError: Error importing numpy: you should not try to import numpy from
        its source directory; please exit the numpy source tree, and relaunch
        your python interpreter from there.
```
