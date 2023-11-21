From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Tue, 21 Nov 2023 23:18:16 +0000
Message-ID: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Import nixpkgs with `crossSystem = lib.systems.examples.aarch64-android;`
2. Use `llvmPackages_latest.compiler-rt` or any package which depends on it, like `stdenv.cc`.

In short: `nix build github:axelkar/min-compiler-rt-bug-producer`

### Build log

https://gist.github.com/axelkar/c4c45ffbb3231bd7683b145504424862

Ends in
```
-- Installing: /nix/store/ac019r3g5494nc3gpnyxm59gr4zjrkzy-compiler-rt-libc-aarch64-unknown-linux-android-16.0.6/lib/linux/libclang_rt.builtins-aarch64-android.a
ln: failed to create symbolic link './crtbeginS.o': File exists
```
### Additional context

Maybe related:
I haven't gotten `lib.systems.examples.aarch64-android-prebuilt` to not fail when using Cargo via oxcalica's rust-overlay at an infinite recursion of bionic -> kernel headers -> rsync -> openssl with a bunch of splices in between.

### Notify maintainers

@dtzWill
@ericson2314
@lovek323
@primeos
@alyssais
@RaitoBezarius
@rrbutani
@sternenseemann

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/cz973qsjldbw4x7fx0rwcvhr9k645vz2-source`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269077
