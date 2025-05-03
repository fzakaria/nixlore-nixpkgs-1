From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ponyc on aarch64-linux
Date: Sat, 03 May 2025 17:21:30 +0000
Message-ID: <403967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403967
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `ponyc` for `aarch64-linux`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295981449

### Relevant log output
```console
<snip>
[100%] Linking CXX executable /build/source/build/release/libponyc.tests
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
CMakeFiles/libponyc.tests.dir/compiler_serialisation.cc.o: in function `CompilerSerialisationTest::test_pass_ast(char const*)':
compiler_serialisation.cc:(.text+0x48): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `__stack_chk_guard@@GLIBC_2.17' defined in .data.rel.ro section in /nix/store/z3nhrl96ba4ccrvl6r4c259g58giiicl-glibc-2.40-66/lib/ld-linux-aarch64.so.1
/nix/store/ix9mh0yqi95fhnqw87sww35jgjwl7wg1-binutils-2.44/bin/ld: compiler_serialisation.cc:(.text+0x48): warning: too many GOT entries for -fpic, please recompile with -fPIC
/nix/store/ix9mh0yqi95fhnqw87sww35jgjwl7wg1-binutils-2.44/bin/ld: final link failed
collect2: error: ld returned 1 exit status
make[3]: *** [test/libponyc/CMakeFiles/libponyc.tests.dir/build.make:968: /build/source/build/release/libponyc.tests] Error 1
make[2]: *** [CMakeFiles/Makefile2:588: test/libponyc/CMakeFiles/libponyc.tests.dir/all] Error 2
make[1]: *** [Makefile:136: all] Error 2
make[1]: Leaving directory '/build/source/build/build_release'
make: *** [Makefile:195: build] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250428.a80e650`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/yhkbsp6jl23gk35bjmb28yn8q0ghb9dk-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403967
