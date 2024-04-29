From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 15.0.0 -> 16.0.0
Date: Mon, 29 Apr 2024 16:24:00 +0000
Message-ID: <307306.c2083162656@nixpkgs.nixlore.dev>
In-Reply-To: <307306@nixpkgs.nixlore.dev>
References: <307306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307306#issuecomment-2083162656
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdal` fails for me in `test_vsiaz_fake_write`
```
/build/source/build/autotest/gcore/vsiaz.py:700: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'Failed' object has no attribute 'msg'") raised in repr()] Failed object at 0x7ffec90f7e20>
msg = 0, pytrace = True

    def __init__(self, msg: Optional[str] = None, pytrace: bool = True) -> None:
        if msg is not None and not isinstance(msg, str):
            error_msg = (  # type: ignore[unreachable]
                "{} expected string as 'msg' parameter, got '{}' instead.\n"
                "Perhaps you meant to use a mark?"
            )
>           raise TypeError(error_msg.format(type(self).__name__, type(msg).__name__))
E           TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
E           Perhaps you meant to use a mark?

/nix/store/89hrs5x213f2h077mdfcqa2is08wfff6-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/outcomes.py:25: TypeError
----------------------------- Captured stderr call -----------------------------
ERROR 1: PUT of /vsiaz/test_copy/file.tif failed
```
