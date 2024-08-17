From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quickemu
Date: Sat, 17 Aug 2024 15:15:30 +0000
Message-ID: <335394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335394
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build quickemu, eg: nix shell nixpkgs#quickemu

### Build log
```
💥 maturin failed
  Caused by: Can't find /build/cryptography-40.0.1/Cargo.toml (in /build/cryptography-40.0.1)
error: builder for '/nix/store/vyizb4f7y4885fmg2nzg3l78axmswyni-python3.11-cryptography-40.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Validating consistency between /build/cryptography-40.0.1/src/rust/Cargo.lock and /build/cryptography-40.0.1-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing maturinBuildHook
       > ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ maturin build --jobs=8 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/cryptography-40.0.1/dist
       > 💥 maturin failed
       >   Caused by: Can't find /build/cryptography-40.0.1/Cargo.toml (in /build/cryptography-40.0.1)
       For full logs, run 'nix log /nix/store/vyizb4f7y4885fmg2nzg3l78axmswyni-python3.11-cryptography-40.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/jrzxx493m6qwdlgrz0rcn5s39rlcv1ch-python3-3.11.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0jh36i0nn8lmqw7yi2kl6d053gc0vz1-ceph-18.2.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yx5pcbv0z0bqqin4ij8iwbiiak1504zf-qemu-9.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/94ha7f9dnz7cw541a9gm4b0gs2kkdhnm-quickemu-4.9.6.drv' failed to build
```
### Additional context

Worked prior to update referenced below.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.11 (Vicuna), 24.11.20240814.c3aa7b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/sfycwi72zfjsspidinx56ajaiffpyh17-source`
```
I use flakes.
```
 • Updated input 'nixpkgs':
        'github:nixos/nixpkgs/a58bc8ad779655e790115244571758e8de055e3d' (2024-08-11)
      → 'github:nixos/nixpkgs/c3aa7b8938b17aebd2deecf7be0636000d62a2b9' (2024-08-14)
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335394
