From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Non deterministic build failure: zynaddsubfx
Date: Sun, 03 Nov 2024 19:56:14 +0000
Message-ID: <353482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353482
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Select package zynaddsubfx for installation in current nixos-unstable.
2. Run rebuild and it fails.

### Build log

```
unpacking 1 channels...
building the system configuration...
error: builder for '/nix/store/iaf4hq11dvj1zk2l0i1xy5ilv76wsk1x-zynaddsubfx-3.0.6.drv' failed with exit code 8;
       last 25 log lines:
       >
       > # Statistics
       >
       > Ports:
       > * checked (and not disabled): 803
       > * disabled: 6
       >
       > Time (incl. IO wait):
       > * total: 5s
       > * per port (checked or disabled): 6.18ms
       >
       > # Port checker test summary
       >
       > **FAILURE!**
       >
       > Error: port-checker has returned 1.
       >
       >
       > 98% tests passed, 1 tests failed out of 54
       >
       > Total Test time (real) =   9.23 sec
       >
       > The following tests FAILED:
       >         53 - PortChecker (Failed)
       > Errors while running CTest
       For full logs, run 'nix log /nix/store/iaf4hq11dvj1zk2l0i1xy5ilv76wsk1x-zynaddsubfx-3.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/ilf5jvpc8na67qp6z8z39sfgwq3aj3z1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8z9b0d3si0fijxv4pbbrbgwigwa7nscx-nixos-system-arrakis-24.11.20241102.7ffd9ae.drv' failed to build
```

Full build failure log at https://gist.github.com/nipsy/eb88b5fa1bfcdeb61c8fc583f19abf02.

### Notify maintainers

@kira-bruneau 

### Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353482
