From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: x86_64-unknown-linux-gnu-nolibc-gcc with `hostPlatform` and `buildPlatform` gcc arch set
Date: Sun, 25 Feb 2024 00:21:30 +0000
Message-ID: <291271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291271
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Have nixpkgs `hostPlatfrom` and `buildPlatform` set to the following. The build of `x86_64-unknown-linux-gnu-nolibc-gcc` only appears and fails when additionally to `buildPlatfrom` also setting `hostPlatform`.
```nix
{
  gcc = {
    arch = "alderlake";
    tune = "alderlake";
  };
}
```
2. Rebuild NixOS

### Build log
```
x86_64-unknown-linux-gnu-ranlib /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/libgcov.a
parts="crtbegin.o crtbeginS.o crtbeginT.o crtend.o crtendS.o crtprec32.o crtprec64.o crtprec80.o crtfastmath.o";                                    \
for file in $parts; do                                  \
  rm -f /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/$file;               \
  /nix/store/rxm0wiqq8il1wbya3wjsihv0ybcvw7mj-coreutils-9.3/bin/install -c -m 644 $file /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/;    \
  case $file in                                         \
    *.a)                                                \
      x86_64-unknown-linux-gnu-ranlib ../.././gcc/$file ;;      \
  esac;                                                 \
done
/nix/store/mfhh24qqg5mc1azhz5cqr7q29706ff1y-bash-5.2-p15/bin/bash ../../../gcc-12.3.0/libgcc/../mkinstalldirs /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
/nix/store/rxm0wiqq8il1wbya3wjsihv0ybcvw7mj-coreutils-9.3/bin/install -c -m 644 unwind.h /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
/nix/store/mfhh24qqg5mc1azhz5cqr7q29706ff1y-bash-5.2-p15/bin/bash ../../../gcc-12.3.0/libgcc/../mkinstalldirs /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
/nix/store/rxm0wiqq8il1wbya3wjsihv0ybcvw7mj-coreutils-9.3/bin/install -c -m 644 ../../../gcc-12.3.0/libgcc/gcov.h /nix/store/vmwkhw65kwvkbm3zp41ghnjw523f6klv-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include
make[1]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgcc'
/nix/store/w7qgnvisf3frv015b4sb4jih4wz6pj6a-stdenv-linux/setup: line 150: type: install_name_tool: not found
@nix { "action": "setPhase", "phase": "preFixupLibGccPhase" }
Running phase: preFixupLibGccPhase
mv: cannot stat '/nix/store/fjixq8dxx2j0mkz82wx23rpikicph762-x86_64-unknown-linux-gnu-nolibc-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib/libgcc_s.so': No such file or directory
```
### Additional context

CPU arch tailored build using the following `nix.settings`:
```nix
  {
    max-jobs = 3;
    cores = 7;

    system-features = [ "nixos-test" "benchmark" "big-parallel" "kvm" ]
      ++ [ "gccarch-alderlake" ];
  };
```
### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13-xanmod1, NixOS, 23.11 (Tapir), 23.11.20240207.6832d0d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(jnnk): `""`
 - channels(root): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291271
