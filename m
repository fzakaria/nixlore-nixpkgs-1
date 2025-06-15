From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Sun, 15 Jun 2025 09:04:05 +0000
Message-ID: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```nix
let
  nixpkgs-src = builtins.fetchGit {
    url = "https://github.com/nixos/nixpkgs.git";
    rev = "ee930f9755f58096ac6e8ca94a1887e0534e2d81";
    ref = "nixos-unstable";
  };

  pkgs = import nixpkgs-src {
    systen = "x86_64-linux";
    crossSystem = {
      config = "powerpc64-unknown-linux-gnuabielfv2"; # rustc has no target for linux with ELFv2
      linux-kernel.name = "powerpc64";
      rust.rustcTarget = "powerpc64-unknown-linux-gnu";
    };
    overlays = [
      (final: prev: {
        ncurses = prev.ncurses.overrideAttrs (old: {
          # TODO investigate why `wcwidth` is implicitly declared despite including `wchar.h`
          env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
        });
      })
    ];
  };
in
pkgs.rustc
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: linking with `/nix/store/v4n073z3rcxjghmr8gq6k14ijm1jiyc9-powerpc64-unknown-linux-gnuabielfv2-gcc-wrapper-14.2.1.20250322/bin/powerpc64-unknown-linux-gnuabielfv2-cc` failed: exit status: 1
  |
  = note:  "/nix/store/v4n073z3rcxjghmr8gq6k14ijm1jiyc9-powerpc64-unknown-linux-gnuabielfv2-gcc-wrapper-14.2.1.20250322/bin/powerpc64-unknown-linux-gnuabielfv2-cc" "-Wl,--version-script=/build/rustc53yV2G/list" "-Wl,--no-undefined-version" "-m64" "/build/rustc53yV2G/symbols.o" "<10 object files omitted>" "<sysroot>-std/powerpc64-unknown-linux-gnu/release/deps/std-c840da5499a1f6e8.e3o8xfj4umggcywv9vx0q3k6c.rcgu.rmeta" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/{libpanic_unwind-4b8c419f95a731b4.rlib,libobject-9b0655b477be75fd.rlib,libmemchr-da7ac0e8290838f7.rlib,libaddr2line-4d288973479705ea.rlib,libgimli-c1647f0c3493d040.rlib,librustc_demangle-2b779d31ca87783e.rlib,libstd_detect-56e19dced5814a63.rlib,libhashbrown-027ba566e03a62cf.rlib,librustc_std_workspace_alloc-c913411dc7e701ea.rlib,libminiz_oxide-aec87e8b30c52e80.rlib,libadler2-34026d08a8189bb9.rlib,libunwind-65ff5e645b57ca49.rlib,libcfg_if-91a7cce803cb85ec.rlib,liblibc-70d199cec0445356.rlib,liballoc-b0ef84cdd2e61dd6.rlib,librustc_std_workspace_core-c383d09425e2a60c.rlib,libcore-1d488da80508cd8f.rlib,libcompiler_builtins-913378168e596d65.rlib}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>-std/powerpc64-unknown-linux-gnu/release/build/compiler_builtins-38eb5bd302a3a4fd/out" "-L" "<sysroot>/lib/rustlib/powerpc64-unknown-linux-gnu/lib" "-o" "<sysroot>-std/powerpc64-unknown-linux-gnu/release/deps/libstd-c840da5499a1f6e8.so" "-shared" "-Wl,-soname=libstd-c840da5499a1f6e8.so" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "-Wl,-z,origin" "-Wl,-rpath,$ORIGIN/../lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/9glnd9lcirknl91r055fkspaiqyplfqk-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld: /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/std-c840da5499a1f6e8.std.fa1d52285157070a-cgu.00.rcgu.o: ABI version 1 is not compatible with ABI version 2 output
          /nix/store/9glnd9lcirknl91r055fkspaiqyplfqk-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld: failed to merge target specific data of file /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/std-c840da5499a1f6e8.std.fa1d52285157070a-cgu.00.rcgu.o
# ...
          /nix/store/9glnd9lcirknl91r055fkspaiqyplfqk-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld: failed to merge target specific data of file /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/libcompiler_builtins-913378168e596d65.rlib(compiler_builtins-913378168e596d65.compiler_builtins.41c40d754a2c8a88-cgu.08.rcgu.o)
          /nix/store/9glnd9lcirknl91r055fkspaiqyplfqk-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld: /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/libcompiler_builtins-913378168e596d65.rlib(compiler_builtins-913378168e596d65.compiler_builtins.41c40d754a2c8a88-cgu.09.rcgu.o): ABI version 1 is not compatible with ABI version 2 output
          /nix/store/9glnd9lcirknl91r055fkspaiqyplfqk-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld: failed to merge target specific data of file /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage1-std/powerpc64-unknown-linux-gnu/release/deps/libcompiler_builtins-913378168e596d65.rlib(compiler_builtins-913378168e596d65.compiler_builtins.41c40d754a2c8a88-cgu.09.rcgu.o)
          collect2: error: ld returned 1 exit status


error: could not compile `std` (lib) due to 1 previous error
Build completed unsuccessfully in 0:00:51
```
### Additional context

- [This comment mentions a distro which automatically patches rustc to compile for ABI v2](https://github.com/rust-lang/rust/issues/60617#issuecomment-490302963)
- As we know the target ABI via `stdenv.hostPlatform`, we should do the same for our rustc IMHO.
   -  The status quo is, that rust is just unusable  for ABI v2.
- This is an particular issue for only AFAICT PowerPC

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250612.fd48718`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/wucke13/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/wucke13/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/wucke13/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/wucke13/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wv7x01fjp05n40yb263wlrm0hvhzbyn-lix-2.93.0/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416907
