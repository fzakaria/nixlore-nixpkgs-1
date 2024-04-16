From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cpp version provided by Clang fails to process fortran files
Date: Tue, 16 Apr 2024 11:29:33 +0000
Message-ID: <304528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304528
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On `darwin-aarch64`, the `cpp` version provided by Clang fails to process fortran file (not output is produced). This a problem for one of the package I maintain, because it relies on `cpp` to preprocess Fortran files (see #304516)

Oddly the `cpp` version that ships with Apple's Clang is not affected by this problem

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
cat<<EOF>hello.f90
#define WORLD "world"
program hello
  write(*,*) "Hello ", WORLD, "!"
end program hello
EOF
```
2. With `cpp` from Nixpkgs:
```
nix-shell -p clang -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/tags/23.11.tar.gz --command "cpp -Wno-unused-command-line-argument hello.f90"
```
(no output)

3. With Apple's Clang:
```
/usr/bin/cpp hello.f90
```
Output:
```fortran
# 1 "hello.f90"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 417 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "hello.f90" 2


program hello
  write(*,*) "Hello ", "world", "!"
end program hello
```
4. With GNU `cpp`:
```
nix-shell -p gcc -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/tags/23.11.tar.gz
/nix/store/fyv7my6g5yfgbhrfpqc9yg5iggyx21l2-gcc-wrapper-12.3.0/bin/cpp hello.f90
```
Output:
```fortran
# 0 "hello.f90"
# 0 "<interne>"
# 0 "<ligne-de-commande>"
# 1 "hello.f90"


program hello
  write(*,*) "Hello ", "world", "!"
end program hello
```### Expected behavior

I would expect Apple's Clang and Nixpkgs' version to behave the same. The GNU version is not affected either.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304528
