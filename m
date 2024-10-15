From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiocache: 0.12.2 -> 0.12.3
Date: Tue, 15 Oct 2024 13:21:08 +0000
Message-ID: <344605.c2413901883@nixpkgs.nixlore.dev>
In-Reply-To: <344605@nixpkgs.nixlore.dev>
References: <344605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344605#issuecomment-2413901883
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/s7yi0csjra2yx6r3i7s5syh3b60k7904-python3.12-aiocache-0.12.3.drv' failed with exit code 1;
last 25 log lines:
>             res = await cache.get(Keys.KEY)
>             assert res is None
>
>             async with RedLock(cache, Keys.KEY, lease=5):
>                 res = await cache.get(Keys.KEY)
>                 if res is not None:
>                     return
>                 await asyncio.sleep(0.1)
>                 await cache.set(Keys.KEY, "value")
>
>         await asyncio.gather(dummy(), dummy(), dummy(), dummy())
>         assert cache._add.call_count == 4
>         assert cache.get.call_count == 8
> >       assert cache.set.call_count == 1, cache.set.call_args_list
> E       AssertionError: [call(<Keys.KEY: 'key'>, 'value'),
> E          call(<Keys.KEY: 'key'>, 'value'),
> E          call(<Keys.KEY: 'key'>, 'value')]
> E       assert 3 == 1
> E        +  where 3 = <function set at 0x7ffff51dc860>.call_count
> E        +    where <function set at 0x7ffff51dc860> = RedisCache (127.0.0.1:6379).set
>
> tests/acceptance/test_lock.py:74: AssertionError
> =========================== short test summary info ============================
> FAILED tests/acceptance/test_lock.py::TestRedLock::test_locking_dogpile[redis_cache] - AssertionError: [call(<Keys.KEY: 'key'>, 'value'),
> ============ 1 failed, 802 passed, 1 deselected in 61.01s (0:01:01) ============
```
