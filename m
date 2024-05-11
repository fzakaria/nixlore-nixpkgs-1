From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.deepsparse: init at 1.8.0
Date: Sat, 11 May 2024 15:25:39 +0000
Message-ID: <287857.r2051222170@nixpkgs.nixlore.dev>
In-Reply-To: <287857@nixpkgs.nixlore.dev>
References: <287857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287857#pullrequestreview-2051222170
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 287857` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.deepsparse
- python311Packages.deepsparse.dist
- python312Packages.deepsparse
- python312Packages.deepsparse.dist

  8 packages built:

- python311Packages.py-machineid
- python311Packages.py-machineid.dist
- python311Packages.sparsezoo
- python311Packages.sparsezoo.dist
- python312Packages.py-machineid
- python312Packages.py-machineid.dist
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist

`pythonImportsCheckPhase` fails with the following
```
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: deepsparse
Traceback (most recent call last):
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/cpu.py", line 135, in _parse_arch_bin
    info_str = subprocess.check_output(file_path).decode("utf-8")
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/33752yykc8r75jxvpcvpcynm22il4ch7-python3-3.11.9/lib/python3.11/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/33752yykc8r75jxvpcvpcynm22il4ch7-python3-3.11.9/lib/python3.11/subprocess.py", line 548, in run
    with Popen(*popenargs, **kwargs) as process:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/33752yykc8r75jxvpcvpcynm22il4ch7-python3-3.11.9/lib/python3.11/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/33752yykc8r75jxvpcvpcynm22il4ch7-python3-3.11.9/lib/python3.11/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
OSError: [Errno 8] Exec format error: '/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/arch.bin'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/33752yykc8r75jxvpcvpcynm22il4ch7-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/__init__.py", line 33, in <module>
    from .engine import *
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/engine.py", line 29, in <module>
    from deepsparse.benchmark import BenchmarkResults
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/benchmark/__init__.py", line 19, in <module>
    from .ort_engine import *
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/benchmark/ort_engine.py", line 50, in <module>
    ARCH = cpu_architecture()
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/cpu.py", line 198, in cpu_architecture
    arch = _parse_arch_bin()
           ^^^^^^^^^^^^^^^^^
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/cpu.py", line 54, in __call__
    self.memo[args] = self.f(*args)
                      ^^^^^^^^^^^^^
  File "/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/cpu.py", line 143, in _parse_arch_bin
    raise OSError(error_msg.format(ex))
OSError: Neural Magic: Encountered exception while trying to read arch.bin: [Errno 8] Exec format error: '/nix/store/hpdjkgrhdi83nwz48h929ss75zi4s6i2-python3.11-deepsparse-1.6.1/lib/python3.11/site-packages/deepsparse/arch.bin'
```
the commit messages should also be amended to fit [our conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions) (i.e., `<pkg>: init at <version>` instead of `<pkgs>: <version>`
