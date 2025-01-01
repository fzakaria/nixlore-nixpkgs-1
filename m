From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.strawberry-graphql
Date: Wed, 01 Jan 2025 12:37:16 +0000
Message-ID: <369939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369939
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `git checkout master`
2. `nix build -f . python312Packages.strawberry-graphql`

## Build log

Build Log
```
error: builder for '/nix/store/3h9gl4xprnyynk21q6la4lsb2cjnnxxb-python3.12-strawberry-graphql-0.254.0.drv' failed with exit code 1;
       last 25 log lines:
       >   /nix/store/zx6gfbpzcs60wnbd8d1fd2m7hnim3pvq-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object RequestHandler.start at 0x7fffe9d46740>
       >
       >   Traceback (most recent call last):
       >     File "/nix/store/iilldmc1dgjrs9mb9ykx4swl8zdsqrqy-python3.12-aiohttp-3.11.9/lib/python3.12/site-packages/aiohttp/web_protocol.py", line 636, in start
       >       self.transport.close()
       >     File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/asyncio/selector_events.py", line 1211, in close
       >       super().close()
       >     File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/asyncio/selector_events.py", line 875, in close
       >       self._loop.call_soon(self._call_connection_lost, None)
       >     File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/asyncio/base_events.py", line 794, in call_soon
       >       self._check_closed()
       >     File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/asyncio/base_events.py", line 540, in _check_closed
       >       raise RuntimeError('Event loop is closed')
       >   RuntimeError: Event loop is closed
       >
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =============================== inline snapshot ================================
       > =========================== short test summary info ============================
       > FAILED tests/experimental/pydantic/test_fields.py::test_types[AnyHttpUrl-str] - AssertionError: assert <class 'pydantic.networks.AnyHttpUrl'> is <class 'str'>
       > FAILED tests/experimental/pydantic/test_fields.py::test_types[HttpUrl-str] - AssertionError: assert <class 'pydantic.networks.HttpUrl'> is <class 'str'>
       > FAILED tests/experimental/pydantic/test_fields.py::test_types[PostgresDsn-str] - AssertionError: assert <class 'pydantic.networks.PostgresDsn'> is <class 's...
       > FAILED tests/experimental/pydantic/test_fields.py::test_types[RedisDsn-str] - AssertionError: assert <class 'pydantic.networks.RedisDsn'> is <class 'str'>
       > = 4 failed, 1776 passed, 80 skipped, 8 xfailed, 4 xpassed, 71 warnings in 38.98s =
       For full logs, run 'nix log /nix/store/3h9gl4xprnyynk21q6la4lsb2cjnnxxb-python3.12-strawberry-graphql-0.254.0.drv'.
```
## Additional context

Breaks netbox on nixpkgs unstable, blocks https://github.com/NixOS/nixpkgs/pull/369931

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 24.11 (Vicuna), 24.11.20241227.d49da4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/salp9r9j3pj9cwqf06wchs16hy8g882k-source`

## Notify maintainers

@Izorkin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369939
