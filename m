From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Tue, 15 Oct 2024 20:34:29 +0000
Message-ID: <343743.c2414975150@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2414975150
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 343743`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2sc

  :x: 4 packages failed to build:

- python311Packages.rerun-sdk
- python311Packages.rerun-sdk.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist

  :white_check_mark: 16 packages built:

- binaryen
- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- pagefind
- rerun
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- tel
- tinygo
- vlang

Those 4 are failing with the following:
```
=================================== FAILURES ===================================
___________________________ test_multiprocessing_gc ____________________________

    def test_multiprocessing_gc() -> None:
        rr.init("rerun_example_multiprocessing_gc")

        proc = multiprocessing.Process(
            target=task,
        )
        proc.start()
        proc.join(5)
        if proc.is_alive():
            # Terminate so our test doesn't get stuck
            proc.terminate()
>           assert False, "Process deadlocked during gc.collect()"
E           AssertionError: Process deadlocked during gc.collect()
E           assert False

rerun_py/tests/unit/test_multiprocessing_gc.py:34: AssertionError
=========================== short test summary info ============================
FAILED rerun_py/tests/unit/test_multiprocessing_gc.py::test_multiprocessing_gc - AssertionError: Process deadlocked during gc.collect()
```
