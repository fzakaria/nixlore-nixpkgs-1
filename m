From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.anyio (test timeout)
Date: Sun, 05 Jan 2025 08:11:34 +0000
Message-ID: <371079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371079
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build python312Packages.anyio (on staging, but it could probably happen on master too)
2. wait for about 12 hours, then kill one of the test workers

The issue is not immediately reproducible.

## Build log
```
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.6.2, hypothesis-6.112.2, mock-3.14.0, xdist-3.6.1
32 workers [1122 items]  m
....................................................................s... [  6%]
..........s..s..........s.................s..s........ss................ [ 12%]
........................................................................ [ 19%]
.....................................................................s.. [ 25%]
..s..........s...............s.......................................... [ 32%]
........................................................................ [ 38%]
........................................................................ [ 44%]
........................................x............................... [ 51%]
........................................................................ [ 57%]
........................................................................ [ 64%]
..........s.........s................................................... [ 70%]
........................................................................ [ 77%]
.........................................................s.............. [ 83%]
.............s....x..x...........................................x...... [ 89%]
...................x...................................................x [ 96%]
.....................................[gw22] node down: Not properly terminated
F
replacing crashed worker gw22
33 workers [1122 items]  ....                                                                          [100%]
=================================== FAILURES ===================================
__________________________ tests/test_from_thread.py ___________________________
[gw22] linux -- Python 3.12.8 /nix/store/84p99s2lkpgd4jab49z835g330pa3vkr-python3-3.12.8/bin/python3.12
worker 'gw22' crashed while running 'tests/test_from_thread.py::TestBlockingPortal::test_raise_baseexception_from_task[asyncio]'
=========================== short test summary info ============================
SKIPPED [1] tests/test_fileio.py:178: Only makes sense on Windows
SKIPPED [1] tests/test_fileio.py:190: Path.from_uri() is only available on Python 3.13+
SKIPPED [1] tests/test_debugging.py:102: Generator based coroutines have been removed in Python 3.11
SKIPPED [3] tests/test_fileio.py:390: os.lchmod() is not available
SKIPPED [1] tests/test_fileio.py:136: Drive only makes sense on Windows
SKIPPED [3] tests/streams/test_tls.py:400: could not import 'truststore': No module named 'truststore'
SKIPPED [3] tests/test_fileio.py:245: Could not find a suitable block device
SKIPPED [1] tests/test_fileio.py:358: Path.full_match() is only available on Python 3.13+
SKIPPED [1] tests/test_taskgroups.py:1109: Generator based coroutines have been removed in Python 3.11
SKIPPED [1] tests/test_taskgroups.py:1088: Generator based coroutines have been removed in Python 3.11
FAILED tests/test_from_thread.py::TestBlockingPortal::test_raise_baseexception_from_task[asyncio]
===== 1 failed, 1099 passed, 16 skipped, 6 xfailed in 47178.88s (13:06:18) =====
```
## Additional context

## Metadata

## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371079
