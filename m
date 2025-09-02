From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Tue, 02 Sep 2025 07:20:29 +0000
Message-ID: <396295.c3244094225@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-3244094225
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396295`
Commit: [`831e9edf99bf394250808d164d0a931769bd93c7`](https://github.com/NixOS/nixpkgs/commit/831e9edf99bf394250808d164d0a931769bd93c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/831e9edf99bf394250808d164d0a931769bd93c7..pull/396295/head))
Merge: [`e2ba9ace2396c2783255a785e6a471d213866fb9`](https://github.com/NixOS/nixpkgs/commit/e2ba9ace2396c2783255a785e6a471d213866fb9)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/17395010498

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- levmar
- meshlab
- meshlab-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- levmar
- meshlab
- meshlab-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- meshlab
- meshlab-unstable

  :white_check_mark: 1 package built:

- levmar

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- levmar
- meshlab
- meshlab-unstable

---

`x86_64-linux` was broken by `ispc`

error
ispc> Running:  ./tests/func-tests/reduce-add-float16.ispc.run
ispc>  Done 1576 / 1576
ispc>
ispc> Executed 1567 / 1576 (9 skipped)
ispc>
ispc> PASSRATE (1565/1567) = 99%
ispc>
ispc> 1565 / 1576 tests PASSED
ispc> 2 / 1576 tests FAILED compilation
ispc>   ./tests/func-tests/round-float16-uniform.ispc
ispc>   ./tests/func-tests/round-float16-varying.ispc
ispc> 0 / 1576 tests FAILED execution
ispc> 9 / 1576 tests SKIPPED
ispc>   ./tests/func-tests/select-short-vec-func.ispc
ispc>   ./tests/func-tests/transcendentals-10-0.ispc
ispc>   ./tests/func-tests/transcendentals-sincos-uniform-float16.ispc
ispc>   ./tests/func-tests/transcendentals-sincos-uniform.ispc
ispc>   ./tests/func-tests/transcendentals-sincos-varying-float16.ispc
ispc>   ./tests/func-tests/transcendentals-sincos-varying.ispc
ispc>   ./tests/func-tests/xe-task-count.ispc
ispc>   ./tests/func-tests/xe-task-index-1.ispc
ispc>   ./tests/func-tests/xe-task-index.ispc
ispc> NEW COMPFAILS:
ispc>   ./tests/func-tests/round-float16-uniform.ispc
ispc>   ./tests/func-tests/round-float16-varying.ispc
error: Cannot build '/nix/store/22i6kfi7p37l1fh5y0ajqx99khz4gmd9-ispc-1.28.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/g8clr0xwp70zw5bs27p9g9y1p3ziz8x7-ispc-1.28.1
       Last 25 log lines:
       > Running:  ./tests/func-tests/reduce-add-float16.ispc.run
       >  Done 1576 / 1576
       >
       > Executed 1567 / 1576 (9 skipped)
       >
       > PASSRATE (1565/1567) = 99%
       >
       > 1565 / 1576 tests PASSED
       > 2 / 1576 tests FAILED compilation
       >        ./tests/func-tests/round-float16-uniform.ispc
       >   ./tests/func-tests/round-float16-varying.ispc
       > 0 / 1576 tests FAILED execution
       > 9 / 1576 tests SKIPPED
       >    ./tests/func-tests/select-short-vec-func.ispc
       >   ./tests/func-tests/transcendentals-10-0.ispc
       >    ./tests/func-tests/transcendentals-sincos-uniform-float16.ispc
       >  ./tests/func-tests/transcendentals-sincos-uniform.ispc
       >  ./tests/func-tests/transcendentals-sincos-varying-float16.ispc
       >  ./tests/func-tests/transcendentals-sincos-varying.ispc
       >  ./tests/func-tests/xe-task-count.ispc
       >   ./tests/func-tests/xe-task-index-1.ispc
       >         ./tests/func-tests/xe-task-index.ispc
       > NEW COMPFAILS:
       >    ./tests/func-tests/round-float16-uniform.ispc
       >   ./tests/func-tests/round-float16-varying.ispc
       For full logs, run:
         nix log /nix/store/22i6kfi7p37l1fh5y0ajqx99khz4gmd9-ispc-1.28.1.drv
error: Cannot build '/nix/store/a9jc743m80fg99jjl93v2qdvc6jhh7nn-embree-4.4.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6ajdkq69gafdd5wdwzrwzxi5h5rg8zqh-embree-4.4.0
error: Cannot build '/nix/store/3d7npiy3siqyz60bba9ja7i7451dysrl-meshlab-2023.12.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bvxav55bg2cxsymfldrghvxr1yg8lsl2-meshlab-2023.12
error: Cannot build '/nix/store/pidrwb4v1lvm9d34mqc31a2qakf17im8-meshlab-unstable-2023.12-unstable-2025-02-21.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bhx6niyrs7qfsxfyrdcbbmrp0ri0bld6-meshlab-unstable-2023.12-unstable-2025-02-21
error: Cannot build '/nix/store/2ki4j7k296wggbljmllsdsqrhkkxwd0r-review-shell.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/nndx3xvz4a7yyqkmw5lc7zpk77zhhc2g-review-shell
2 packages failed to build:
meshlab meshlab-unstable

got build log for '/nix/store/czyvy3zd1cfxagar5wirjgmghy2l4zyp-levmar-2.6.drv^*' from 'daemon'
error: build log of '/nix/store/3d7npiy3siqyz60bba9ja7i7451dysrl-meshlab-2023.12.drv^*' is not available
error: build log of '/nix/store/pidrwb4v1lvm9d34mqc31a2qakf17im8-meshlab-unstable-2023.12-unstable-2025-02-21.drv^*' is not available
error: build log of '/nix/store/bvxav55bg2cxsymfldrghvxr1yg8lsl2-meshlab-2023.12' is not available
error: build log of '/nix/store/bhx6niyrs7qfsxfyrdcbbmrp0ri0bld6-meshlab-unstable-2023.12-unstable-2025-02-21' is not available
