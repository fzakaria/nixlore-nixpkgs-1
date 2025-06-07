From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc13: 13.3.0 -> 13.4.0
Date: Sat, 07 Jun 2025 12:03:43 +0000
Message-ID: <414678.c2952407214@nixpkgs.nixlore.dev>
In-Reply-To: <414678@nixpkgs.nixlore.dev>
References: <414678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414678#issuecomment-2952407214
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414678`
Commit: `2d0631683eaa8c9caf667f274bffb3652ac1e99a`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- gnat13Packages.gpr2

  :x: 4 packages failed to build:

- ghdl-gcc
- gnat13Packages.gnatprove
- python313Packages.myhdl
- python313Packages.myhdl.dist

  :white_check_mark: 57 packages built:

- alire
- cnijfilter_2_80
- cnijfilter_4_00
- coq_8_5
- coq_8_6
- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- eepers
- florist
- gcc13
- gcc13.info
- gcc13.man
- gcc13Stdenv
- gccgo13
- gccgo13.info
- gccgo13.man
- gfortran13
- gfortran13.info
- gfortran13.man
- ghdl (ghdl-mcode)
- ghdl-llvm
- gnat
- gnat.info
- gnat.man
- gnat13Packages.gnatcoll-core
- gnat13Packages.gnatcoll-cpp
- gnat13Packages.gnatcoll-db2ada
- gnat13Packages.gnatcoll-gmp
- gnat13Packages.gnatcoll-iconv
- gnat13Packages.gnatcoll-lzma
- gnat13Packages.gnatcoll-omp
- gnat13Packages.gnatcoll-postgres
- gnat13Packages.gnatcoll-python3
- gnat13Packages.gnatcoll-readline
- gnat13Packages.gnatcoll-sql
- gnat13Packages.gnatcoll-sqlite
- gnat13Packages.gnatcoll-syslog
- gnat13Packages.gnatcoll-xref
- gnat13Packages.gnatcoll-zlib
- gnat13Packages.gnatinspect
- gnat13Packages.gprbuild
- gnat13Packages.gprbuild-boot
- gnat13Packages.xmlada
- ocamlPackages.elina
- powerjoular
- python312Packages.cocotb
- python312Packages.cocotb.dist
- python312Packages.myhdl
- python312Packages.myhdl.dist
- python313Packages.cocotb
- python313Packages.cocotb.dist
- uasm
- yosys-ghdl

---

Error logs: `x86_64-linux`

ghdl-gcc
<pre>source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./gcc-14-20250322/ltmain.sh
fixing libtool script ./gcc-14-20250322/libgo/config/ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/5zj4bhyb4v9wfqp798b451skiwgzn34y-ghdl-gcc-5.0.1 --disable-werror --enable-synth --with-gcc=gcc-14.2.1.20250322
gcc (GCC) 13.4.0
Copyright (C) 2023 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Use full IEEE library
Build machine is: x86_64-unknown-linux-gnu
cannot find gcc/BASE-VER in gcc-14.2.1.20250322</pre>

gnat13Packages.gnatprove
<pre>   [Ada]          flow_types.adb
   [Ada]          flow_utility.adb
   [Ada]          flow_visibility.adb
   [Ada]          gnat2why-assumptions.adb
   [Ada]          gnat2why-borrow_checker.adb
   [Ada]          gnat2why-decls.adb
   [Ada]          gnat2why-error_messages.adb
   [Ada]          gnat2why-subprograms.adb
   [Ada]          gnat2why-tables.adb
   [Ada]          gnat2why-types.adb
   [Ada]          gnat2why-util.adb
gnat2why-borrow_checker.adb:1603:07: error: missing case value: "N_Formal_Package_Declaration"
gnat2why-borrow_checker.adb:3239:15: error: duplication of choice value: "N_Formal_Package_Declaration" at line 3153

   compilation of gnat2why-borrow_checker.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile:75: build] Error 4
make[1]: Leaving directory '/build/source/gnat2why'
make: *** [Makefile:134: gnat2why] Error 2</pre>

python313Packages.myhdl
<pre>    assert analyze(issue_18, dout, din, addr, we, clk) == 0

myhdl/test/bugs/test_issue_40.py::test_issue_40
  /build/source/myhdl/test/bugs/test_issue_40.py:30: UserWarning:
      analyze()/verify(): Deprecated usage: See http://dev.myhdl.org/meps/mep-114.html
    assert conversion.analyze(mpegChannel, clk, rst) == 0

myhdl/test/bugs/test_issue_40.py::test_issue_40
  /nix/store/dl91cbp8j2yn6sbmbvxabr9n21ab4hkb-python3.13-myhdl-unstable-2022-04-26/lib/python3.13/site-packages/myhdl/conversion/_toVerilog.py:321: ToVerilogWarning: Signal is driven but not read: s_tx_data_xor_mask_r
    warnings.warn("%s: %s" % (_error.UnreadSignal, s._name),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_bug_1740778.py::test_bug_1740778 - OSError: [Errno 28] No space left on device
FAILED test_bug_1835792.py::test_bug_1835792 - OSError: [Errno 28] No space left on device
============ 2 failed, 36 passed, 2 xpassed, 433 warnings in 2.35s =============
make: *** [Makefile:15: iverilog] Error 1
make: Leaving directory '/build/source/myhdl/test/bugs'
[FAILED] make -C myhdl/test/bugs iverilog
</pre>
