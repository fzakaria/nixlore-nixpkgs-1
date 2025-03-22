From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ponyc
Date: Sat, 22 Mar 2025 18:10:28 +0000
Message-ID: <392168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392168
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Master

### Steps to reproduce

Attempt to build `ponyc`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292160914

### Relevant log output
```console
<snip>
[ 75%] Built target libponyc
[ 75%] Building C object src/ponyc/CMakeFiles/ponyc.dir/main.c.o
[ 76%] Generating libponyc-standalone.a
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
cp: cannot stat 'libstdc++.a': No such file or directory
make[3]: *** [src/libponyc/CMakeFiles/libponyc-standalone.dir/build.make:71: src/libponyc/libponyc-standalone.a] Error 1
make[2]: *** [CMakeFiles/Makefile2:457: src/libponyc/CMakeFiles/libponyc-standalone.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
[ 77%] Linking CXX executable /build/source/build/release/ponyc
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 77%] Built target ponyc
make[1]: *** [Makefile:136: all] Error 2
make[1]: Leaving directory '/build/source/build/build_release'
make: *** [Makefile:191: build] Error 2
```
### Additional context

Full log: https://gist.github.com/LordMZTE/6e3934ef8b7d17ec5213f1f64d4c9cd7

A bisect reveals that this broke during this merge of staging: https://github.com/NixOS/nixpkgs/pull/386822

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250321.fbcdd2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/alqr0cg0rjhs8xlcaymshgln2lx00vn9-source`

### Notify maintainers

@kamilchm
@patternspandemic
@redvers
@numinit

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392168
