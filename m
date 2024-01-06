From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: orjson on RISC-V
Date: Sat, 06 Jan 2024 10:13:05 +0000
Message-ID: <279133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279133
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. The following flake does not build on my machine (x86_64) with latest nixos-unstable

```
{
  description = "Reproduce orjson cross-compilation";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs-cross = import nixpkgs {
          inherit system;
          crossSystem = {
            config = "riscv64-unknown-linux-gnu";
          };
        };
      in
      {
        devShell =
          pkgs-cross.mkShell
            {
              buildInputs = with pkgs-cross; [
                (python3.withPackages
                  (ps: with ps; [
                    orjson
                  ]))

              ];
            };
      }
    );
}

```

### Build log

```
❯ nix develop -L
warning: Git tree '/home/jonas/dev/minimal-orjson' is dirty
python3.11-orjson> Sourcing python-remove-tests-dir-hook
python3.11-orjson> Sourcing python-remove-bin-bytecode-hook.sh
python3.11-orjson> Sourcing pypa-build-hook
python3.11-orjson> Using pypaBuildPhase
python3.11-orjson> Sourcing pypa-install-hook
python3.11-orjson> Using pypaInstallPhase
python3.11-orjson> Sourcing python-namespaces-hook
python3.11-orjson> Sourcing python-catch-conflicts-hook.sh
python3.11-orjson> Running phase: unpackPhase
python3.11-orjson> unpacking source archive /nix/store/2rmzx4mdpf7n1270k0a5jlv88gh5n2ig-source
python3.11-orjson> source root is source
python3.11-orjson> Executing cargoSetupPostUnpackHook
python3.11-orjson> unpacking source archive /nix/store/gsx2jfjck6cvsac4r6fa3dnm2694h3m0-orjson-3.9.10-vendor.tar.gz
python3.11-orjson> Finished cargoSetupPostUnpackHook
python3.11-orjson> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/util.py
python3.11-orjson> Running phase: patchPhase
python3.11-orjson> Executing cargoSetupPostPatchHook
python3.11-orjson> Validating consistency between /build/source/Cargo.lock and /build/orjson-3.9.10-vendor.tar.gz/Cargo.lock
python3.11-orjson> Finished cargoSetupPostPatchHook
python3.11-orjson> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.11-orjson> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.11-orjson> Running phase: configurePhase
python3.11-orjson> no configure script, doing nothing
python3.11-orjson> Running phase: buildPhase
python3.11-orjson> Executing maturinBuildHook
python3.11-orjson> ++ env CC_RISCV64GC_UNKNOWN_LINUX_GNU=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-cc CXX_RISCV64GC_UNKNOWN_LINUX_GNU=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-c++ CARGO_TARGET_RISCV64GC_UNKNOWN_LINUX_GNU_LINKER=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc HOST_CXX=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ maturin build --jobs=4 --frozen --target riscv64gc-unknown-linux-gnu --manylinux off --strip --release
python3.11-orjson> 📦 Including license file "/build/source/LICENSE-APACHE"
python3.11-orjson> 📦 Including license file "/build/source/LICENSE-MIT"
python3.11-orjson> 🍹 Building a mixed python/rust project
python3.11-orjson> 🔗 Found pyo3-ffi bindings
python3.11-orjson> 💥 maturin failed
python3.11-orjson>   Caused by: Couldn't find any python interpreters. Please specify at least one with -i
error: builder for '/nix/store/i1dd1yg3040b2nkb3dlnb661bvq7zplm-python3.11-orjson-3.9.10-riscv64-unknown-linux-gnu.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing maturinBuildHook
       > ++ env CC_RISCV64GC_UNKNOWN_LINUX_GNU=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-cc CXX_RISCV64GC_UNKNOWN_LINUX_GNU=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-c++ CARGO_TARGET_RISCV64GC_UNKNOWN_LINUX_GNU_LINKER=/nix/store/s51i92lc3wgxbzml2gcn2y3h3450f15m-riscv64-unknown-linux-gnu-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/cc HOST_CXX=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/c++ maturin build --jobs=4 --frozen --target riscv64gc-unknown-linux-gnu --manylinux off --strip --release
       > 📦 Including license file "/build/source/LICENSE-APACHE"
       > 📦 Including license file "/build/source/LICENSE-MIT"
       > 🍹 Building a mixed python/rust project
       > 🔗 Found pyo3-ffi bindings
       > 💥 maturin failed
       >   Caused by: Couldn't find any python interpreters. Please specify at least one with -i
       For full logs, run 'nix log /nix/store/i1dd1yg3040b2nkb3dlnb661bvq7zplm-python3.11-orjson-3.9.10-riscv64-unknown-linux-gnu.drv'.
error: 1 dependencies of derivation '/nix/store/4pkwdd3qvimi4448iwhwi021va5xj7d7-python3-riscv64-unknown-linux-gnu-3.11.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ykb2n94mc4g6pgvvhkh7sijzc6m4rhlp-nix-shell-riscv64-unknown-linux-gnu-env.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@misuzu 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279133
