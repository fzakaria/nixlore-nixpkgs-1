From: "yeongrokgim" <yeongrokgim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_gdb is broken for aarch64 (fix included)
Date: Mon, 15 Jul 2024 00:08:00 +0000
Message-ID: <327222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327222
X-GitHub-Login: yeongrokgim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

cudaPackages.cuda_gdb is broken for aarch64.

> NOTE: aarch64 includes both `jetson` and `sbsa`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install latest nix on `aarch64-linux` system (e.g. Linux docker container on Apple Silicon Mac, Graviton instance on AWS, Nvidia Jetson device, Raspberry Pi)
2. Try use `cuda_gdb`, i.e. run `nix-shell -p cudaPackages.cuda_gdb`
3. Above command fails with `error: builder for '/nix/store/7vpsami0lvf57jic5hgh30d52z241n22-cuda_gdb-12.2.140.drv' failed with exit code 1;` 

### Expected behavior

Derivation success without an error.

### Screenshots

```bash
$ uname -a
Linux srmp002 5.10.104-tegra #1 SMP PREEMPT Wed Aug 10 20:17:07 PDT 2022 aarch64 aarch64 aarch64 GNU/Linux
```

```bash
$ nix repl
Nix 2.21.1
Type :? for help.
nix-repl> builtins.currentSystem
"aarch64-linux"
```

```bash
$ cat ~/.config/nixpkgs/config.nix
{
  allowUnfree = true;
  cudaCapabilities = [ "7.2" ];
}
```

```bash
$ nix-shell -p cudaPackages.cuda_gdb
this derivation will be built:
  /nix/store/7vpsami0lvf57jic5hgh30d52z241n22-cuda_gdb-12.2.140.drv
building '/nix/store/7vpsami0lvf57jic5hgh30d52z241n22-cuda_gdb-12.2.140.drv'...
structuredAttrs is enabled
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Sourcing mark-for-cudatoolkit-root-hook
Sourcing auto-add-cuda-compat-runpath-hook
Running phase: unpackPhase
unpacking source archive /nix/store/xx4487izfd3017jkimfid01x2wl9vh70-cuda_gdb-linux-aarch64-12.2.140-archive.tar.xz
source root is cuda_gdb-linux-aarch64-12.2.140-archive
setting SOURCE_DATE_EPOCH to timestamp 1692168695 of file cuda_gdb-linux-aarch64-12.2.140-archive/LICENSE
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
Moving /nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140/bin to /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin
shrinking /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdbserver
shrinking /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
checking for references to /build/ in /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin...
patching script interpreter paths in /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin
stripping (with command strip and flags -S -p) in  /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140
checking for references to /build/ in /nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140...
patching script interpreter paths in /nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140
automatically fixing dependencies for ELF files
{'append_rpaths': [PosixPath('$ORIGIN')],
 'extra_args': [],
 'ignore_missing': ['libcuda.so', 'libcuda.so.*'],
 'libs': [PosixPath('/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib'),
          PosixPath('/nix/store/mfdgjqnirprrmwdbmahzjkl1mfi5i5i8-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib')],
 'paths': [PosixPath('/nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin'),
           PosixPath('/nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdbserver
searching for dependencies of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdbserver
    libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
setting interpreter of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
searching for dependencies of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
    libexpat.so.1 -> not found!
    libgmp.so.10 -> found: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib
    libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib:/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/7vpsami0lvf57jic5hgh30d52z241n22-cuda_gdb-12.2.140.drv' failed with exit code 1;
       last 25 log lines:
       >  'extra_args': [],
       >  'ignore_missing': ['libcuda.so', 'libcuda.so.*'],
       >  'libs': [PosixPath('/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib'),
       >           PosixPath('/nix/store/mfdgjqnirprrmwdbmahzjkl1mfi5i5i8-gmp-with-cxx-6.3.0-dev/lib'),
       >           PosixPath('/nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib')],
       >  'paths': [PosixPath('/nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin'),
       >            PosixPath('/nix/store/2v9byr4crdf6jxr93rp8nivrvwd1nk72-cuda_gdb-12.2.140')],
       >  'recursive': True,
       >  'runtime_dependencies': []}
       > setting interpreter of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdbserver
       > searching for dependencies of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdbserver
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > setting interpreter of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       > searching for dependencies of /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libgmp.so.10 -> found: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib:/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/p1llnv0djgzkdy8llxmizzsff43cax9j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix-store -l /nix/store/7vpsami0lvf57jic5hgh30d52z241n22-cuda_gdb-12.2.140.drv'.
```

### Additional context

I also made an investigation and corresponding fix. https://github.com/NixOS/nixpkgs/pull/326247

### Notify maintainers

- @ConnorBaker
- @SomeoneSerge
- @NixOS/cuda-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info
copying path '/nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.104-tegra, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327222
