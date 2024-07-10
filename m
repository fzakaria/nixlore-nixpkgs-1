From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `kotlin-native` fails due to read-only cache in `/nix/store/...`
Date: Wed, 10 Jul 2024 11:56:49 +0000
Message-ID: <326109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326109
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm starting with Kotlin and tried out the "hello world" example in https://kotlinlang.org/docs/native-command-line-compiler.html#compile-the-code-from-the-console using the native compiler. Compilation fails  with
```bash
$ kotlinc-native hello.kt -o hello
error: compilation failed: /nix/store/zcxx8z1kgqfiv7n0j2yaz6hkb5z5gbqg-kotlin-native-1.9.23/klib/cache/linux_x64STATIC-pl: Read-only file system
...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. create the file hello.kt with the following content
```kotlin
fun main() {
    println("hello world")
}
```
2. run `kotlinc-native -o hello ./hello.kt`

### Expected behavior
Compilation succeeds.

### Notify maintainers

@fabianhjr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2355.d032c1a6dfad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(user): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326109
