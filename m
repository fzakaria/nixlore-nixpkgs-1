From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.gnu64.stdenv.cc
Date: Thu, 23 May 2024 22:12:02 +0000
Message-ID: <314113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314113
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.gnu64.stdenv.cc` on `x86_64-linux`

### Build log
```
for file in $parts; do					\
  rm -f /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/$file;		\
  /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/install -c -m 644 $file /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/;	\
  case $file in 					\
    *.a)						\
      x86_64-unknown-linux-gnu-ranlib ../.././gcc/$file ;;	\
  esac;							\
done
/nix/store/3c54hwp1zji0h8yl66860cp8zp2vsrzv-bash-5.2p26/bin/bash ../../../gcc-13.2.0/libgcc/../mkinstalldirs /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
/nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/install -c -m 644 unwind.h /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
/nix/store/3c54hwp1zji0h8yl66860cp8zp2vsrzv-bash-5.2p26/bin/bash ../../../gcc-13.2.0/libgcc/../mkinstalldirs /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
/nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/install -c -m 644 ../../../gcc-13.2.0/libgcc/gcov.h /nix/store/1136y5fjsg2bx45kzq09y17l8csw4y8l-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
make[1]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgcc'
/nix/store/00j6q7yfcwf5ic46rz9amrfgv5sjrnhh-stdenv-linux/setup: line 150: type: install_name_tool: not found
@nix { "action": "setPhase", "phase": "preFixupLibGccPhase" }
Running phase: preFixupLibGccPhase
mv: cannot stat '/nix/store/pkynkfrc2ndwy920ngbggjhdhmngq5zi-x86_64-unknown-linux-gnu-nolibc-gcc-13.2.0-lib/x86_64-unknown-linux-gnu/lib/libgcc_s.so': No such file or directory
```
### Additional context

This failure occurs a few attributes down in stdenv though not exactly sure where.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.156, NixOS, 24.05 (Uakari), 24.05.20240418.bc279bb`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/314113
