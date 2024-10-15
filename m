From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Tue, 15 Oct 2024 12:49:34 +0000
Message-ID: <348786.c2413826501@nixpkgs.nixlore.dev>
In-Reply-To: <348786@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#issuecomment-2413826501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently stuck on this error. Also happens with `python312` instead of `python3Minimal`.
```
python3>   + Exception Group Traceback (most recent call last):
python3>   |   File "/build/Python-3.13.0/./Tools/jit/build.py", line 28, in <module>
python3>   |     args.target.build(pathlib.Path.cwd(), comment=comment, force=args.force)
python3>   |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 214, in build
python3>   |     stencil_groups = asyncio.run(self._build_stencils())
python3>   |                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3>   |   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/runners.py", line 194, in run
python3>   |     return runner.run(main)
python3>   |            ^^^^^^^^^^^^^^^^
python3>   |   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/runners.py", line 118, in run
python3>   |     return self._loop.run_until_complete(task)
python3>   |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3>   |   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete
python3>   |     return future.result()
python3>   |            ^^^^^^^^^^^^^^^
python3>   |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 189, in _build_stencils
python3>   |     async with asyncio.TaskGroup() as group:
python3>   |                ^^^^^^^^^^^^^^^^^^^
python3>   |   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/taskgroups.py", line 145, in __aexit__
python3>   |     raise me from None
python3>   | ExceptionGroup: unhandled errors in a TaskGroup (2 sub-exceptions)
python3>   +-+---------------- 1 ----------------
python3>     | Traceback (most recent call last):
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 181, in _compile
python3>     |     return await self._parse(o)
python3>     |            ^^^^^^^^^^^^^^^^^^^^
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 89, in _parse
python3>     |     self._handle_section(wrapped_section["Section"], group)
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 330, in _handle_section
python3>     |     value, base = group.symbols[section["Info"]]
python3>     |                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
python3>     | KeyError: 6
python3>     +---------------- 2 ----------------
python3>     | Traceback (most recent call last):
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 181, in _compile
python3>     |     return await self._parse(o)
python3>     |            ^^^^^^^^^^^^^^^^^^^^
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 89, in _parse
python3>     |     self._handle_section(wrapped_section["Section"], group)
python3>     |   File "/build/Python-3.13.0/Tools/jit/_targets.py", line 330, in _handle_section
python3>     |     value, base = group.symbols[section["Info"]]
python3>     |                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
python3>     | KeyError: 6
python3>     +------------------------------------
python3> Exception ignored in: <function BaseSubprocessTransport.__del__ at 0x7ffff6d66d40>
python3> Traceback (most recent call last):
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/base_subprocess.py", line 126, in __del__
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/base_subprocess.py", line 104, in close
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/unix_events.py", line 568, in close
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/unix_events.py", line 592, in _close
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/base_events.py", line 795, in call_soon
python3>   File "/nix/store/wv9yil24n76q102qwfqjrn735ra7158d-python3-minimal-3.12.6/lib/python3.12/asyncio/base_events.py", line 541, in _check_closed
python3> RuntimeError: Event loop is closed
python3> make: *** [Makefile:3027: jit_stencils.h] Error 1
```
