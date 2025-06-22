From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lp_solve (cross-compilation)
Date: Sun, 22 Jun 2025 21:38:48 +0000
Message-ID: <419102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419102
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/applications/science/math/lp_solve/default.nix

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-build '<nixpkgs>' -I nixpkgs=channel:nixos-unstable \
--arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' \
-A lp_solve
```
I initially encountered the issue when I tried cross-compiling libreoffice (https://github.com/NixOS/nixpkgs/issues/419090).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
unpacking 'https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz' into the Git cache...
this derivation will be built:
  /nix/store/90prrhnd23fgdmjb5rq0qfb7dm01nlan-lp_solve-aarch64-unknown-linux-gnu-5.5.2.11.drv
building '/nix/store/90prrhnd23fgdmjb5rq0qfb7dm01nlan-lp_solve-aarch64-unknown-linux-gnu-5.5.2.11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/d46699jalnkwbk8nq6fzd0g76gqyihiz-lp_solve_5.5.2.11_source.tar.gz
source root is lp_solve_5.5
setting SOURCE_DATE_EPOCH to timestamp 1609404500 of file "lp_solve_5.5/lp_lib.h"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
+ :
+ src='../lp_MDO.c ../shared/commonlib.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../colamd/colamd.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
+ c=cc
++ mktemp -d /build/lp_solve_XXXXXX
+ MYTMP=/build/lp_solve_UACi8r
+ echo '#include <stdlib.h>'
+ echo '#include <stdio.h>'
+ echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'
+ cc /build/lp_solve_UACi8r/platform.c -o /build/lp_solve_UACi8r/platform
ccc: line 12: cc: command not found
error: builder for '/nix/store/90prrhnd23fgdmjb5rq0qfb7dm01nlan-lp_solve-aarch64-unknown-linux-gnu-5.5.2.11.drv' failed with exit code 127;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/d46699jalnkwbk8nq6fzd0g76gqyihiz-lp_solve_5.5.2.11_source.tar.gz
       > source root is lp_solve_5.5
       > setting SOURCE_DATE_EPOCH to timestamp 1609404500 of file "lp_solve_5.5/lp_lib.h"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > + :
       > + src='../lp_MDO.c ../shared/commonlib.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../colamd/colamd.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
       > + c=cc
       > ++ mktemp -d /build/lp_solve_XXXXXX
       > + MYTMP=/build/lp_solve_UACi8r
       > + echo '#include <stdlib.h>'
       > + echo '#include <stdio.h>'
       > + echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'
       > + cc /build/lp_solve_UACi8r/platform.c -o /build/lp_solve_UACi8r/platform
       > ccc: line 12: cc: command not found
       For full logs, run:
         nix log /nix/store/90prrhnd23fgdmjb5rq0qfb7dm01nlan-lp_solve-aarch64-unknown-linux-gnu-5.5.2.11.drv
```
### Additional context

_"Can Hydra reproduce this build failure?"_ section needs _"I don't know how to use Hydra"_ answer option... There are some builds, but I can only assume they aren't using cross-compilation?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.05 (Warbler), 25.05.804391.b2485d569675`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/isn4amvqb1q05bmqv3cafximysqgjr4a-nixos-25.05/nixos`

### Notify maintainers

@sergei-mironov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419102
