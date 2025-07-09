From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: re-enable darwin tests
Date: Wed, 09 Jul 2025 21:25:17 +0000
Message-ID: <423574.c3054100519@nixpkgs.nixlore.dev>
In-Reply-To: <423574@nixpkgs.nixlore.dev>
References: <423574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423574#issuecomment-3054100519
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423574`
Commit: `bb73c5755eee27b0ff2d21d3a82a7808897944cb`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python313Packages.pebble
- python313Packages.pebble.dist

  :white_check_mark: 4 packages built:

- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist

  :white_check_mark: 4 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python313Packages.pebble
- python313Packages.pebble.dist

---

Error logs: `x86_64-darwin`

python313Packages.pebble
<pre>  /nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in thread started by <bound method Thread._bootstrap of <Thread(Thread-119 (spurious_wakeup_function), started daemon 13601529856)>>: None

  Traceback (most recent call last):
    File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/threading.py", line 1014, in _bootstrap
      self._bootstrap_inner()
      ~~~~~~~~~~~~~~~~~~~~~^^
    File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/threading.py", line 1047, in _bootstrap_inner
      self._delete()
      ~~~~~~~~~~~~^^
    File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/threading.py", line 1052, in _delete
      del _active[get_ident()]
          ~~~~~~~^^^^^^^^^^^^^
  KeyError: None

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_process_pool_fork.py::TestProcessPool::test_process_pool_map_timeout_chunks - TimeoutError: [Errno Task timeout] 1.8
====== 1 failed, 406 passed, 3 skipped, 143 warnings in 205.03s (0:03:25) ======</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pebble
<pre>
test/test_pebble.py::TestWaitForThreads::test_waitforthreads_spurious
  /nix/store/fzj5bnmwkd6a1gdfkqgrfj8znvmbksh2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in thread started by: <bound method Thread._bootstrap of <Thread(Thread-119 (spurious_wakeup_function), stopped daemon 12969013248)>>

  Traceback (most recent call last):
    File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1032, in _bootstrap
      self._bootstrap_inner()
    File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1079, in _bootstrap_inner
      self._delete()
    File "/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/threading.py", line 1111, in _delete
      del _active[get_ident()]
          ~~~~~~~^^^^^^^^^^^^^
  KeyError: None

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_map_timeout_chunks - TimeoutError: [Errno Task timeout] 1.8
====== 1 failed, 406 passed, 3 skipped, 143 warnings in 196.68s (0:03:16) ======</pre>

---

It's interesting... the failure mode is a bit different for me. Some of the builds pass and others don't, but apparently a bit random, too...
