From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pygame-ce
Date: Sun, 08 Sep 2024 18:32:47 +0000
Message-ID: <340572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340572
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. build python3Packages.pygame-ce

### Build log
```
nix build --print-build-logs /mnt/source-codes/0-projectos/museoa/nixpkgs/Master#python311Packages.pygame-ce
python3.11-pygame-ce> Sourcing python-remove-tests-dir-hook
python3.11-pygame-ce> Sourcing python-catch-conflicts-hook.sh
python3.11-pygame-ce> Sourcing python-remove-bin-bytecode-hook.sh
python3.11-pygame-ce> Sourcing pypa-build-hook
python3.11-pygame-ce> Using pypaBuildPhase
python3.11-pygame-ce> Sourcing python-runtime-deps-check-hook
python3.11-pygame-ce> Using pythonRuntimeDepsCheckHook
python3.11-pygame-ce> Sourcing pypa-install-hook
python3.11-pygame-ce> Using pypaInstallPhase
python3.11-pygame-ce> Sourcing python-imports-check-hook.sh
python3.11-pygame-ce> Using pythonImportsCheckPhase
python3.11-pygame-ce> Sourcing python-namespaces-hook
python3.11-pygame-ce> Sourcing python-catch-conflicts-hook.sh
python3.11-pygame-ce> Running phase: unpackPhase
python3.11-pygame-ce> unpacking source archive /nix/store/acf9vmx8j496mr7vah5ip7b3zsiq8rw9-source
python3.11-pygame-ce> source root is source
python3.11-pygame-ce> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/window_test.py
python3.11-pygame-ce> Running phase: patchPhase
python3.11-pygame-ce> applying patch /nix/store/vbb1qfy68s9kpld7s7v0pr8csyfdl66k-fix-dependency-finding.patch
python3.11-pygame-ce> patching file buildconfig/config_darwin.py
python3.11-pygame-ce> Hunk #1 succeeded at 136 (offset -4 lines).
python3.11-pygame-ce> patching file buildconfig/config_unix.py
python3.11-pygame-ce> Hunk #1 succeeded at 238 (offset -2 lines).
python3.11-pygame-ce> applying patch /nix/store/5qwdg9vbvz627m7vc8axbmr2j1jx7mqp-skip-surface-tests.patch
python3.11-pygame-ce> patching file test/surface_test.py
python3.11-pygame-ce> Hunk #1 succeeded at 1245 (offset 154 lines).
python3.11-pygame-ce> Hunk #2 succeeded at 1279 (offset 157 lines).
python3.11-pygame-ce> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.11-pygame-ce> Running phase: configurePhase
python3.11-pygame-ce> Using UNIX configuration...
python3.11-pygame-ce> /nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/sh: line 1: dpkg-architecture: command not found
python3.11-pygame-ce> Hunting dependencies...
python3.11-pygame-ce> SDL     : found 2.30.6
python3.11-pygame-ce> FONT    : found
python3.11-pygame-ce> IMAGE   : found
python3.11-pygame-ce> MIXER   : found
python3.11-pygame-ce> SCRAP   : found
python3.11-pygame-ce> PORTMIDI: found
python3.11-pygame-ce> PORTTIME: found
python3.11-pygame-ce> FREETYPE: found 26.1.20
python3.11-pygame-ce> If you get compiler errors during install, double-check
python3.11-pygame-ce> the compiler flags in the "Setup" file.
python3.11-pygame-ce> no configure script, doing nothing
python3.11-pygame-ce> Running phase: buildPhase
python3.11-pygame-ce> Executing pypaBuildPhase
python3.11-pygame-ce> Creating a wheel...
python3.11-pygame-ce> * Getting build dependencies for wheel...
python3.11-pygame-ce> ERROR Missing dependencies:
python3.11-pygame-ce>   cython<=3.0.10
error: builder for '/nix/store/nxgw8zcsd3pnr1mw4xl75sw1knybdh44-python3.11-pygame-ce-2.5.1.drv' failed with exit code 1;
       last 25 log lines:
       > Using UNIX configuration...
       >
       > /nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/sh: line 1: dpkg-architecture: command not found
       >
       > Hunting dependencies...
       > SDL     : found 2.30.6
       > FONT    : found
       > IMAGE   : found
       > MIXER   : found
       > SCRAP   : found
       > PORTMIDI: found
       > PORTTIME: found
       > FREETYPE: found 26.1.20
       >
       > If you get compiler errors during install, double-check
       > the compiler flags in the "Setup" file.
       >
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       >
       > ERROR Missing dependencies:
       >     cython<=3.0.10
       For full logs, run 'nix log /nix/store/nxgw8zcsd3pnr1mw4xl75sw1knybdh44-python3.11-pygame-ce-2.5.1.drv'.
```
### Additional context

Found while reworking SDL2 here: https://github.com/NixOS/nixpkgs/pull/340077

### Notify maintainers

@pbsds (according to meta.maintainers)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.11 (Vicuna), 24.11.20240817.cd7b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
 - nixpkgs: `/nix/store/7w064x8qdgqj0xa1pqmagwbks3jzy1xa-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340572
