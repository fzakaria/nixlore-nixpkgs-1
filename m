From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Sat, 23 Nov 2024 06:21:09 +0000
Message-ID: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `fpc` [on GitHub Actions `macos-13` runner](https://github.com/Rhys-T/nur-packages/actions/runs/11984349814), or [on hydra.nixos.org](https://hydra.nixos.org/build/277902402)

## Build log

Relevant lines(?) of Build Log
```
[…]
/nix/store/w95g6dz0b7byi4w2mgvmwpl692pilqf1-coreutils-9.5/bin/mkdir -p x86_64/units/x86_64-darwin
/nix/store/2avfl53rf1zp3mnxiibldk691bdhgg8c-fpc-binary-3.2.2/bin/fpc -Ur -Xs -O2 -n -Xs -Fux86_64 -Fusystems -Fu/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/rtl/units/x86_64-darwin -Fix86_64 -FE. -FUx86_64/units/x86_64-darwin -dRELEASE -dx86_64 -dGDB -dBROWSERLOG -Fux86 pp.pas
[…many, many warnings about "argument unused during compilation"…]
ld: warning: directory not found for option '-F/nix/store/shxqmqga0h2nfyyzjmsi4rjm4pmj7zrz-CoreFoundation-10.12/Library/Frameworks'
ld: library not found for -lc
An error occurred while linking 
pp.pas(252,36) Error: Error while linking
pp.pas(252,36) Fatal: There were 1 errors compiling module, stopping
Fatal: Compilation aborted
Error: /nix/store/2avfl53rf1zp3mnxiibldk691bdhgg8c-fpc-binary-3.2.2/bin/ppcx64 returned an error exitcode
make[6]: *** [Makefile:4283: ppcx64] Error 1
make[6]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
make[5]: *** [Makefile:4331: next] Error 2
make[5]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
make[4]: *** [Makefile:4335: ppc1] Error 2
make[4]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
make[3]: *** [Makefile:4347: cycle] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc/compiler'
make[2]: *** [Makefile:2800: compiler_cycle] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
make[1]: *** [Makefile:2832: build-stamp.x86_64-darwin] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-fpc-3.2.2.drv-0/fpcbuild-3.2.2/fpcsrc'
make: *** [Makefile:2306: fpcsrc/build-stamp.x86_64-darwin] Error 2
```
Full log: https://gist.github.com/Rhys-T/a276376c739404e172759b1499aefe2d

## Additional context

At first I thought this was the same problem as #352655, because it was getting the same `ld: library not found for -lc` error that that always seems to cause. But I've tried setting `sandbox = true`, moving `Xcode.app` aside, and moving `/Library/Developer` aside, and it still consistently fails on GitHub Actions. I looked into it further, and [it's also started failing on hydra.nixos.org recently](https://hydra.nixos.org/build/277902402). The same exact derivation (`/nix/store/z48sn4y3756894b14x0r88b21x7wc973-fpc-3.2.2.drv`) builds correctly on my local (`x86_64-darwin`, macOS 10.15) machine, whether or not I set `sandbox = true`.

**Edit**: Just to clarify, when testing locally, I was either setting `NIX_PATH` to the current tarball, or using the `nixpkgs` flake, so the difference in behavior has nothing to do with my local system's channels or overlays.

## Metadata

### GitHub Actions (failing)

 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source`

### Local (successful)

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

@7c6f434c

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358328
