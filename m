From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hvm
Date: Wed, 12 Mar 2025 04:35:47 +0000
Message-ID: <389150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389150
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build *hvm*

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix log /nix/store/pah37sn7jvw71az9cz4jv6gbqx89bjvq-hvm-2.0.22.drv | ansifilter
got build log for '/nix/store/pah37sn7jvw71az9cz4jv6gbqx89bjvq-hvm-2.0.22.drv' from 'daemon'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ahzc890ipjfbnc7p4162fg5q4zazzqvw-hvm-2.0.22.tar.gz
source root is hvm-2.0.22.tar.gz
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/hvm-2.0.22.tar.gz/Cargo.lock and /build/hvm-2.0.22-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling libc v0.2.155
   Compiling utf8parse v0.2.1
   Compiling colorchoice v1.0.1
   Compiling anstyle v1.0.7
   Compiling is_terminal_polyfill v1.70.0
   Compiling anstyle-query v1.0.3
   Compiling cc v1.0.97
   Compiling strsim v0.11.1
   Compiling clap_lex v0.7.0
   Compiling highlight_error v0.1.1
   Compiling anstyle-parse v0.2.4
   Compiling TSPL v0.0.13
   Compiling anstream v0.6.14
   Compiling clap_builder v4.5.2
   Compiling num_cpus v1.16.0
   Compiling hvm v2.0.22 (/build/hvm-2.0.22.tar.gz)
   Compiling clap v4.5.4
warning: hvm@2.0.22: WARNING: CUDA compiler not found. HVM will not be able to run on GPU.
    Finished `release` profile [optimized] target(s) in 14.99s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 24 --profile release --target x86_64-unknown-linux-gnu --offline --
   Compiling memchr v2.7.2
   Compiling regex-syntax v0.8.3
   Compiling log v0.4.21
   Compiling lazy_static v1.4.0
   Compiling same-file v1.0.6
   Compiling linked-hash-map v0.5.6
   Compiling similar v2.5.0
warning: hvm@2.0.22: WARNING: CUDA compiler not found. HVM will not be able to run on GPU.
   Compiling console v0.15.8
   Compiling walkdir v2.5.0
   Compiling aho-corasick v1.1.3
   Compiling bstr v1.9.1
   Compiling regex-automata v0.4.6
   Compiling globset v0.4.14
   Compiling insta v1.39.0
   Compiling hvm v2.0.22 (/build/hvm-2.0.22.tar.gz)
    Finished `release` profile [optimized] target(s) in 18.30s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/hvm-27039ab2bb788297)

running 1 test
test hvm::test_f24 ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/hvm-e1f5929caaababc3)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/run.rs (target/x86_64-unknown-linux-gnu/release/deps/run-f94a9fcc38fd8c48)

running 2 tests
stored new snapshot /build/hvm-2.0.22.tar.gz/tests/snapshots/run__file@empty.hvm.snap.new
test test_run_programs ... FAILED
test test_run_examples ... ok

failures:

---- test_run_programs stdout ----
testing "/build/hvm-2.0.22.tar.gz/tests/programs/empty.hvm"...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: tests/snapshots/run__file@empty.hvm.snap
Snapshot: file@empty.hvm
Source: tests/run.rs:46
Input file: tests/programs/empty.hvm
────────────────────────────────────────────────────────────────────────────────
Expression: rust_output
────────────────────────────────────────────────────────────────────────────────
-old snapshot
+new results
────────────┬───────────────────────────────────────────────────────────────────
    0     0 │ exit status: 101
          1 │+
    1     2 │ thread 'main' panicked at src/ast.rs:545:41:
    2     3 │ missing `@main` definition
    3     4 │ note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
────────────┴───────────────────────────────────────────────────────────────────
snapshot assertion from glob for 'file@empty.hvm' failed in line 46

  testing "/build/hvm-2.0.22.tar.gz/tests/programs/empty.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/hello-world.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/hello-world.hvm", C...
  testing (io) "/build/hvm-2.0.22.tar.gz/tests/programs/io/basic.hvm", C...
  testing (io) "/build/hvm-2.0.22.tar.gz/tests/programs/io/invalid-name.hvm", C...
  testing (io) "/build/hvm-2.0.22.tar.gz/tests/programs/io/open1.hvm", C...
  testing (io) "/build/hvm-2.0.22.tar.gz/tests/programs/io/open2.hvm", C...
  testing (io) "/build/hvm-2.0.22.tar.gz/tests/programs/io/open3.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/list.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/list.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/numeric-casts.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/numeric-casts.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/f24.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/f24.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/i24.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/i24.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/u24.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/tests/programs/numerics/u24.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/tests/programs/safety-check.hvm"...
only testing rust implementation for "/build/hvm-2.0.22.tar.gz/tests/programs/safety-check.hvm"
To update snapshots run `cargo insta review`

thread 'test_run_programs' panicked at /build/hvm-2.0.22-vendor/insta-1.39.0/src/glob.rs:128:9:
glob! resulted in 1 snapshot assertion failure
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    test_run_programs

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 27.97s

error: test failed, to rerun pass `--test run`
```

### Additional context

I can't access hydra because it says 'forbidden'.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250311.68ba7da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jk0k18yl9d6xmbnx1mwshlnsc8xv5j8k-source`

### Notify maintainers
@figsoda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389150
