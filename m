From: "fbegyn" <fbegyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: turbo-1.10.16
Date: Sat, 20 Jan 2024 00:46:41 +0000
Message-ID: <282183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282183
X-GitHub-Login: fbegyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build turbo (either by using `nix-builld $NIXPKGS -A turbo` or `nix shell nixpkgs#turbo`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ahymd2xzzl4iwxmlai66rrvrlaafp97p-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/c1d01i7x5rca3lvwni0yj0x2b32rdfav-turbo-ffi-1.10.16-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/turbo-ffi-1.10.16-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/cc HOST_CXX=/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/c++ cargo build -j 24 --target x86_64-unknown-linux-gnu --frozen --profile release --package turborepo-ffi
   Compiling proc-macro2 v1.0.64
   Compiling unicode-ident v1.0.9
   Compiling quote v1.0.28
   ...
   Compiling hyper v0.14.25
   Compiling turborepo-scm v0.1.0 (/build/source/crates/turborepo-scm)
error[E0412]: cannot find type `Demand` in module `std::any`
  --> crates/turborepo-scm/src/lib.rs:24:17
   |
24 | #[derive(Debug, Error)]
   |                 ^^^^^ not found in `std::any`
   |
   = note: this error originates in the derive macro `Error` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0635]: unknown feature `provide_any`
 --> crates/turborepo-scm/src/lib.rs:2:12
  |
2 | #![feature(provide_any)]
  |            ^^^^^^^^^^^

Some errors have detailed explanations: E0412, E0635.
For more information about an error, try `rustc --explain E0412`.
error: could not compile `turborepo-scm` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
```
### Additional context

I've encountered this during an attempt to get [perses](https://github.com/perses/perses) packaged on Nixos.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.11, NixOS, 23.11 (Tapir), 23.11.20240115.b8dd8be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixos-hardware, stable-22.05, unstable, unstable-small"`
 - channels(francis): `"home-manager, nixos, nixos-hardware, stable-22.05, unstable, unstable-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282183
