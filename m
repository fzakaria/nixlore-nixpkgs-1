From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Mon, 07 Jul 2025 10:29:56 +0000
Message-ID: <397611.c3044373919@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3044373919
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397611`
Commit: `8d7e077a129f30fb5b5a5d9c7b7393c8606403cb`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist
- openroad

  :white_check_mark: 35 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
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
- yosys-synlig

---

Error logs: `aarch64-darwin`

glasgow
<pre>                            "--pin-dck", "15", "--columns", "160", "--rows", "144",
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            "--vblank", "960e-6"])
                            ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/var/nix/builds/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/applet/__init__.py", line 286, in assertBuilds
    target.build_plan().get_bitstream()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/var/nix/builds/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/target/hardware.py", line 241, in get_bitstream
    bitstream_data, stdout_data = self.execute(debug=debug)
                                  ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/var/nix/builds/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/target/hardware.py", line 193, in execute
    raise GatewareBuildError(
        f"gateware build failed with exit code {proc.returncode}; "
        f"re-run `glasgow` without `-q` to view build log")
glasgow.gateware.GatewareBuildError: gateware build failed with exit code 1; re-run `glasgow` without `-q` to view build log

----------------------------------------------------------------------
Ran 263 tests in 261.893s

FAILED (errors=1, skipped=6)</pre>

openroad
<pre>      |                       ^
/nix/var/nix/builds/nix-build-openroad-2.0-unstable-2025-03-01.drv-0/source/third-party/abc/src/bdd/dsd/dsdProc.c:1572:15: warning: variable 'bRes' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
 1572 |     else if ( pR->Type == DSD_NODE_PRIME )
      |               ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/var/nix/builds/nix-build-openroad-2.0-unstable-2025-03-01.drv-0/source/third-party/abc/src/bdd/dsd/dsdProc.c:1603:15: note: uninitialized use occurs here
 1603 |     Cudd_Ref( bRes );
      |               ^~~~
/nix/var/nix/builds/nix-build-openroad-2.0-unstable-2025-03-01.drv-0/source/third-party/abc/src/bdd/dsd/dsdProc.c:1572:10: note: remove the 'if' if its condition is always true
 1572 |     else if ( pR->Type == DSD_NODE_PRIME )
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1573 |     {
/nix/var/nix/builds/nix-build-openroad-2.0-unstable-2025-03-01.drv-0/source/third-party/abc/src/bdd/dsd/dsdProc.c:1565:18: note: initialize the variable 'bRes' to silence this warning
 1565 |     DdNode * bRes;
      |                  ^
      |                   = nullptr
1 warning generated.
2 warnings generated.
[ 79%] Built target libabc
[ 79%] Built target rsz_lib
make: *** [Makefile:146: all] Error 2</pre>
