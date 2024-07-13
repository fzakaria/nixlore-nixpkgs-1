From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbde error - cannot install 'pybde.la'
Date: Sat, 13 Jul 2024 20:36:19 +0000
Message-ID: <326909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326909
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libbde installation returns the following error:
```
Libraries have been installed in:
   /nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/libbde-20221031/libbde'
make[1]: Leaving directory '/build/libbde-20221031/libbde'
Making install in bdetools
make[1]: Entering directory '/build/libbde-20221031/bdetools'
make[2]: Entering directory '/build/libbde-20221031/bdetools'
 /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/mkdir -p '/nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/bin'
  /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash ../libtool   --mode=install /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/install -c bdeinfo bdemount '/nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/bin'
libtool: install: /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/install -c .libs/bdeinfo /nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/bin/bdeinfo
libtool: install: /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/install -c .libs/bdemount /nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/bin/bdemount
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/libbde-20221031/bdetools'
make[1]: Leaving directory '/build/libbde-20221031/bdetools'
Making install in pybde
make[1]: Entering directory '/build/libbde-20221031/pybde'
make[2]: Entering directory '/build/libbde-20221031/pybde'
 /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/mkdir -p '/nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/'
 /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash ../libtool   --mode=install /nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/install -c   pybde.la '/nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/'
libtool:   error(B: error: cannot install 'pybde.la' to a directory not ending in /nix/store/g366m09mxj7q822kgjs4d58mgnwh2s30-libbde-20221031/(B
make[2]: *** [Makefile:709: install-pyexecLTLIBRARIES] Error 1
make[2]: Leaving directory '/build/libbde-20221031/pybde'
make[1]: *** [Makefile:970: install-am] Error 2
make[1]: Leaving directory '/build/libbde-20221031/pybde'
make: *** [Makefile:786: install-recursive] Error 1
error: builder for '/nix/store/y4c31a19qfyaa4anjvp45yazif66y7z5-libbde-20221031.drv' failed with exit code 2
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p libbde`

### Notify maintainers

@eliasp

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, Athena OS, 24.11 (Vicuna), 24.11pre652179.7e7c39ea35c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/athena/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326909
