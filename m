From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.ratarmountcore
Date: Mon, 04 Mar 2024 09:42:05 +0000
Message-ID: <293196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293196
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python3Packages.ratarmountcore*

### Build log

https://hydra.nixos.org/build/251414453/nixlog/1

```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /build/ratarmount-ea43572/core
collected 349 items                                                            

tests/test_AutoMountLayer.py .........                                   [  2%]
tests/test_BlockParallelReaders.py ..................................... [ 13%]
........................................................................ [ 33%]
........................................................................ [ 54%]
........................................................................ [ 75%]
.............                                                            [ 78%]
tests/test_SQLiteBlobFile.py ..                                          [ 79%]
tests/test_SQLiteIndex.py .                                              [ 79%]
tests/test_SQLiteIndexedTar.py ..............................            [ 88%]
tests/test_StenciledFile.py .......................                      [ 94%]
tests/test_UnionMountSource.py ....                                      [ 95%]
tests/test_compressions.py ....                                          [ 97%]
tests/test_factory.py ...                                                [ 97%]
tests/test_utils.py .......                                              [100%]
0 assertions tested.

======================= 349 passed in 149.16s (0:02:29) ========================
Detected Python finalization from running rapidgzip thread.
To avoid this exception you should close all RapidgzipFile objects correctly,
or better, use the with-statement if possible to automatically close it.
terminate called without an active exception
/nix/store/rahjalm3cqgw5vzn6vvvj3ciw2vi4ica-pytest-check-hook/nix-support/setup-hook: line 53:   291 Aborted                 (core dumped) /nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/bin/python3.11 -m pytest
/nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```

### Additional context

This first occurs after updates to `indexed-gzip` and `ratarmountcore` itself.
The failure is not actually in a test, and occurs after the tests run. This indicates that some difference in the way the derivation is executing tests compared to upstream's CI is causing the error.

### Notify maintainers

@mxmlnkn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Not relevant; the log is on Hydra.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293196
