From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.liburing
Date: Sun, 16 Jun 2024 03:20:08 +0000
Message-ID: <320177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320177
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.liburing`

### Build log
```
build flags: -j80 SHELL=/nix/store/gwqh47kdw6y1gv7mfwy0y00s692bs90f-bash-5.2p26/bin/bash
make[1]: Entering directory '/build/liburing/src'
     CC setup.ol
     CC queue.ol
     CC register.ol
     CC syscall.ol
     CC version.ol
     CC nolibc.ol
     CC ffi.ol
     CC setup.os
     CC queue.os
     CC register.os
     CC syscall.os
     CC version.os
     CC nolibc.os
     CC ffi.os
     AR liburing.a
aarch64-unknown-linux-gnu-ar: warning: creating liburing.a
 RANLIB liburing.a
     CC liburing.so.2.5
     AR liburing-ffi.a
     CC liburing-ffi.so.2.5
aarch64-unknown-linux-gnu-ar: warning: creating liburing-ffi.a
 RANLIB liburing-ffi.a
aarch64-unknown-linux-gnu-ld: error: unable to find library -lgcc
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:82: liburing.so.2.5] Error 1
make[1]: *** Waiting for unfinished jobs....
aarch64-unknown-linux-gnu-ld: error: unable to find library -lgcc
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:85: liburing-ffi.so.2.5] Error 1
make[1]: Leaving directory '/build/liburing/src'
make: *** [Makefile:10: all] Error 2
```
### Additional context

Discovered via `nix build github:RossComputerGuy/nixpkgs-llvm-ws#nixosConfigurations.aarch64-linux.config.system.build.toplevel` on the NixOS community aarch64 box.

### Notify maintainers

@NickCao @thoughtpolice

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.158, NixOS, 24.05 (Uakari), 24.05.20240506.6ff120a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320177
