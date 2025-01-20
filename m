From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: disable leak detection in test suite
Date: Mon, 20 Jan 2025 13:42:04 +0000
Message-ID: <375214.c2602460558@nixpkgs.nixlore.dev>
In-Reply-To: <375214@nixpkgs.nixlore.dev>
References: <375214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375214#issuecomment-2602460558
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give more details, here's the snippet of the build failure

```
============================= test session starts ==============================
platform darwin -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.12-nanobind-2.4.0.drv-0/source
configfile: pyproject.toml
testpaths: tests
collected 455 items                                                            

tests/test_callbacks.py .                                                [  0%]
tests/test_chrono.py ..............................................      [ 10%]
tests/test_classes.py ...............................................    [ 20%]
tests/test_eigen.py .................................................... [ 32%]
.................................                                        [ 39%]
tests/test_enum.py ........                                              [ 41%]
tests/test_eval.py ....                                                  [ 41%]
tests/test_exception.py ....................                             [ 46%]
tests/test_functions.py ................................................ [ 56%]
............                                                             [ 59%]
tests/test_holders.py ....................                               [ 63%]
tests/test_inter_module.py .                                             [ 64%]
tests/test_intrusive.py ....                                             [ 65%]
tests/test_issue.py ...                                                  [ 65%]
tests/test_make_iterator.py .....                                        [ 66%]
tests/test_ndarray.py .......s...s.......s........s...............ss.... [ 77%]
..                                                                       [ 78%]
tests/test_stl.py ...................................................... [ 90%]
.....................                                                    [ 94%]
tests/test_stl_bind_map.py ....                                          [ 95%]
tests/test_stl_bind_vector.py .......                                    [ 97%]
tests/test_stubs.py .......                                              [ 98%]
tests/test_thread.py .....                                               [ 99%]
tests/test_typing.py .                                                   [100%]

======================= 449 passed, 6 skipped in 25.13s ========================
/nix/store/58lva3rkdz5qgs7pn8khcj1n7ljsac1a-pytest-check-hook/nix-support/setup-hook: line 30: 37783 Abort trap: 6           /nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3.12 -m pytest

```

And here's the stracktrace from Console.app:

```
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x1823b95d0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x1823f1c20 pthread_kill + 288
2   libsystem_c.dylib             	       0x1822fea30 abort + 180
3   test_callbacks_ext.cpython-312-darwin.so	       0x104adce38 0x104ad8000 + 20024
4   libpython3.12.dylib           	       0x103958374 Py_FinalizeEx + 512
5   libpython3.12.dylib           	       0x103997c20 Py_RunMain + 296
6   libpython3.12.dylib           	       0x10399880c pymain_main + 552
7   libpython3.12.dylib           	       0x103998914 Py_BytesMain + 56
8   dyld                          	       0x182067154 start + 2476
```

This abort happens because of the leak detection, you can find leak report in the linked upstream bug.
