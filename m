From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos
Date: Tue, 24 Oct 2023 14:57:44 +0000
Message-ID: <263157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263157
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build master

### Build log

if i had referenced the package `noto-fonts-emoji` myself:

```
sudo nixos-rebuild switch --flake .#$USER-hammer
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
trace: warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
trace: warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
error: builder for '/nix/store/a0jjpmyflz0pkghkbd9g5wkcwp1jxvz2-nixos-icons-2021-02-24.drv' failed with exit code 2;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash DESTDIR=/nix/store/43nglpyy7ippgm99x44wcnw6bzash57f-nixos-icons-2021-02-24 prefix=
       > make -C icons
       > make[1]: Entering directory '/build/source/icons'
       > convert -background none -resize 16x16 ../logo/nix-snowflake.svg 16x16/apps/nix-snowflake.png
       > convert: time limit exceeded `../logo/nix-snowflake.svg' @ fatal/cache.c/GetImagePixelCache/1707.
       > make[1]: *** [Makefile:22: 16x16/apps/nix-snowflake.png] Error 1
       > make[1]: Leaving directory '/build/source/icons'
       > make: *** [Makefile:14: icons] Error 2
       For full logs, run 'nix log /nix/store/a0jjpmyflz0pkghkbd9g5wkcwp1jxvz2-nixos-icons-2021-02-24.drv'.
error: 1 dependencies of derivation '/nix/store/xf3f5jaw4g6k15yhp8wchbdyx7zv1grq-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-noto-fonts-emoji-2.038.drv-1/source/png/32': Directory not empty
error: 1 dependencies of derivation '/nix/store/hdq2b69isxaih4wsknj01cfhqpk3g7vy-nixos-system-nixos-23.11.20231024.27e1b8e.drv' failed to build
```

otherwise:
```
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
trace: warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
trace: warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
error: builder for '/nix/store/a0jjpmyflz0pkghkbd9g5wkcwp1jxvz2-nixos-icons-2021-02-24.drv' failed with exit code 2;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash DESTDIR=/nix/store/43nglpyy7ippgm99x44wcnw6bzash57f-nixos-icons-2021-02-24 prefix=
       > make -C icons
       > make[1]: Entering directory '/build/source/icons'
       > convert -background none -resize 16x16 ../logo/nix-snowflake.svg 16x16/apps/nix-snowflake.png
       > convert: time limit exceeded `../logo/nix-snowflake.svg' @ fatal/cache.c/GetImagePixelCache/1707.
       > make[1]: *** [Makefile:22: 16x16/apps/nix-snowflake.png] Error 1
       > make[1]: Leaving directory '/build/source/icons'
       > make: *** [Makefile:14: icons] Error 2
       For full logs, run 'nix log /nix/store/a0jjpmyflz0pkghkbd9g5wkcwp1jxvz2-nixos-icons-2021-02-24.drv'.
error: 1 dependencies of derivation '/nix/store/xf3f5jaw4g6k15yhp8wchbdyx7zv1grq-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-noto-fonts-emoji-2.038.drv-2/source/png/32': Directory not empty
error: 1 dependencies of derivation '/nix/store/zi6hr7xmzvgqa0ccwnbljw52ar44dhx9-nixos-system-nixos-23.11.20231024.27e1b8e.drv' failed to build

```

### Additional context

as i found a few commits referencing nixos (like the error) 7 hours ago, i then tried the commit before those, `a9c0720daf7f166918002e6b2fcc272615c95ae0`, which did work.
i haven't performed an actual `git bisect`.

### Notify maintainers

@vcunat (as per my suspicion)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11.20231024.a9c0720`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263157
