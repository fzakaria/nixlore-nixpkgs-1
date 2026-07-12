From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 12 Jul 2026 11:11:17 +0000
Message-ID: <410837.c4950959356@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-4950959356
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`dpcontracts`](https://github.com/deadpixi/contracts) seems abandoned and has broken tests on Python 3.14:
>
> ```
> _____________________________ [doctest] README.rst _____________________________
> 440
> 441     >>> import asyncio
> 442     >>> @require("`a` is an integer", lambda args: isinstance(args.a, int))
> 443     ... @require("`b` is a string", lambda args: isinstance(args.b, str))
> 444     ... @require("every member of `c` should be a boolean",
> 445     ...          lambda args: all(isinstance(x, bool) for x in args.c))
> 446     ... async def func(a, b="Foo", *c):
> 447     ...     await asyncio.sleep(1)
> 448
> 449     >>> asyncio.get_event_loop().run_until_complete(
> UNEXPECTED EXCEPTION: RuntimeError("There is no current event loop in thread 'MainThread'.")
> Traceback (most recent call last):
>   File "<doctest README.rst[75]>", line 1, in <module>
>   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/asyncio/events.py", line 718, in get_event_loop
>     raise RuntimeError('There is no current event loop in thread %r.'
>                        % threading.current_thread().name)
> RuntimeError: There is no current event loop in thread 'MainThread'.
> /build/source/README.rst:449: UnexpectedException
> ```
>
> It's unfortunately a transitive dependency of nix-alien.

The fix for this issue is easy: https://github.com/NixOS/nixpkgs/pull/541014.
