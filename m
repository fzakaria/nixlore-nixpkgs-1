From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.51 -> 0.54
Date: Sat, 28 Jun 2025 12:43:10 +0000
Message-ID: <420461.c3015228010@nixpkgs.nixlore.dev>
In-Reply-To: <420461@nixpkgs.nixlore.dev>
References: <420461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420461#issuecomment-3015228010
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420461`
Commit: `7e445901ed2aefdbdbb01e921f509eebf9e469d1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- glasgow
- glasgow.dist
- openroad

  :white_check_mark: 36 packages built:

- fusesoc
- fusesoc.dist
- mcy
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.edalize
- python312Packages.edalize.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.yosys
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- yosys (python313Packages.yosys)
- sby
- silice
- yosys-bluespec
- yosys-ghdl
- yosys-synlig

---

Error logs: `x86_64-linux`

glasgow
<pre>                            "--pin-dck", "15", "--columns", "160", "--rows", "144",
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            "--vblank", "960e-6"])
                            ^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/software/glasgow/applet/__init__.py", line 286, in assertBuilds
    target.build_plan().get_bitstream()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/source/software/glasgow/target/hardware.py", line 241, in get_bitstream
    bitstream_data, stdout_data = self.execute(debug=debug)
                                  ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/build/source/software/glasgow/target/hardware.py", line 193, in execute
    raise GatewareBuildError(
        f"gateware build failed with exit code {proc.returncode}; "
        f"re-run `glasgow` without `-q` to view build log")
glasgow.gateware.GatewareBuildError: gateware build failed with exit code 1; re-run `glasgow` without `-q` to view build log

----------------------------------------------------------------------
Ran 263 tests in 130.780s

FAILED (errors=1, skipped=6)</pre>

openroad
<pre>IntegrationTest tcl pdn log_compare            =  59.46 sec*proc (107 tests)
IntegrationTest tcl ppl log_compare            = 124.78 sec*proc (119 tests)
IntegrationTest tcl psm log_compare            = 134.96 sec*proc (34 tests)
IntegrationTest tcl rcx log_compare            =  12.40 sec*proc (5 tests)
IntegrationTest tcl rcx passfail               =   1.48 sec*proc (1 test)
IntegrationTest tcl rmp log_compare            =  10.57 sec*proc (10 tests)
IntegrationTest tcl rsz log_compare            = 323.29 sec*proc (154 tests)
IntegrationTest tcl rsz passfail               =   1.26 sec*proc (1 test)
IntegrationTest tcl stt log_compare            =   9.99 sec*proc (7 tests)
IntegrationTest tcl tap log_compare            =  35.66 sec*proc (25 tests)
IntegrationTest tcl upf log_compare            =   3.56 sec*proc (3 tests)
IntegrationTest tcl utl log_compare            =   6.49 sec*proc (6 tests)
IntegrationTest tcl utl passfail               =   1.05 sec*proc (1 test)

Total Test time (real) =  49.96 sec

The following tests FAILED:
        1141 - mpl.io_constraints2.tcl (Failed)                  IntegrationTest tcl mpl log_compare
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
