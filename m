From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph 18.2.4 (via python3.11-cryptography 40.0.1)
Date: Thu, 15 Aug 2024 12:23:21 +0000
Message-ID: <334843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334843
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *ceph* via `nix build github:NixOS/nixpkgs/c3aa7b8938b17aebd2deecf7be0636000d62a2b9#ceph`

### Build log

```
error: builder for '/nix/store/vyizb4f7y4885fmg2nzg3l78axmswyni-python3.11-cryptography-40.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Validating consistency between /build/cryptography-40.0.1/src/rust/Cargo.lock and /build/cryptography-40.0.1-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing maturinBuildHook
       > ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ maturin build --jobs=16 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/cryptography-40.0.1/dist
       > 💥 maturin failed
       >   Caused by: Can't find /build/cryptography-40.0.1/Cargo.toml (in /build/cryptography-40.0.1)
       For full logs, run 'nix log /nix/store/vyizb4f7y4885fmg2nzg3l78axmswyni-python3.11-cryptography-40.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/jrzxx493m6qwdlgrz0rcn5s39rlcv1ch-python3-3.11.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0jh36i0nn8lmqw7yi2kl6d053gc0vz1-ceph-18.2.4.drv' failed to build
```

### Additional context

Happening on current `nixos-unstable` (currently at c3aa7b8938b17aebd2deecf7be0636000d62a2b9), as well as on `master` and `staging`.

Do note that while this looks like a build failure for `python311Packages.cryptography`, `ceph` is the one overriding the package version to something incompatible. The unaltered `cryptography` package builds fine.

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334843
