From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy: 7.3.17 -> 7.3.19
Date: Fri, 28 Mar 2025 08:02:03 +0000
Message-ID: <393847.c2760490018@nixpkgs.nixlore.dev>
In-Reply-To: <393847@nixpkgs.nixlore.dev>
References: <393847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393847#issuecomment-2760490018
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the curses module is broken on Darwin.
```
_curses_cffi.c:6876:32: error: incompatible function pointer types assigning to 'char *(*)(char *, ...)' from 'char *(const char *, ...)' [-Wincompatible-function-pointer-types]
 6876 |   *(char *(* *)(char *, ...))o = tparm;
```
```
Testing whether we can import modules
Traceback (most recent call last):
  File "<module>", line 1, in <module>
  File "/nix/store/5i2z6fd5957048b2j69xzr92nnmb2wds-pypy-7.3.19/pypy-c/lib-python/2.7/curses/__init__.py", line 15, in <module>
    from _curses import *
  File "/nix/store/5i2z6fd5957048b2j69xzr92nnmb2wds-pypy-7.3.19/pypy-c/lib_pypy/_curses.py", line 9, in <module>
    from _curses_cffi import ffi, lib
ImportError: No module named _curses_cffi
```
