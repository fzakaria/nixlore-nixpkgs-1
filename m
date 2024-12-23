From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Slow dynamic linker resolution of shared libraries
Date: Mon, 23 Dec 2024 16:30:34 +0000
Message-ID: <367683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367683
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presently when running a dynamically linked program, it searches its entire `rpath` for a given `DSO` with a `SONAME`. Such as:
```console
nushell> strace -e openat /usr/bin/env out> /dev/null err>| grep 'libc.so'
openat(AT_FDCWD, "/nix/store/nrl5m466dwdscvavf1nqzdnqhszjyy9n-acl-2.3.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nmq6s9l9zlym3qjx76zzrqbp05a63y90-attr-2.5.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nxg637az00fnm705pinlrpjac9b4hgsc-gmp-with-cxx-6.3.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
```

This causes unnecessary `openat` syscalls.

A proposed solution would be to add the `-Wl,-soname=$out/lib/libname.so` to every invocation of the linker for shared objects.

As an experiment, I compiled a share object with the above flag and compiled a test program linked to the previous shared object. The output was:
```console
nushell> strace -e openat ./main
openat(AT_FDCWD, "$PWD/lib.so", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
+++ exited with 0 +++
```
As we can notice, `lib.so` is found immediately without a lookup in `rpath`.

If we run:
```console
nushell> readelf -a main | grep lib.so                                                       12/23/2024 06:19:30 PM
 0x0000000000000001 (NEEDED)             Shared library: [$PWD/lib.so]
```
We notice immediately that `SONAME` has indeed the expected value.

Note: I replaced every instance of the current working directory with `$PWD` in the above code snippets for privacy reasons.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367683
