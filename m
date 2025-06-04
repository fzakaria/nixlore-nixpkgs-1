From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccextractor: Fails to build
Date: Wed, 04 Jun 2025 23:47:22 +0000
Message-ID: <414092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414092
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Building the package fails on 25.05 and unstable.  It succeeded previously on 24.11

### Steps to reproduce

```
$ nix build github:NixOS/nixpkgs/nixos-unstable#ccextractor
```

### Expected behaviour

ccextractor should have built

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/8z6xs2yhqfxhlhjcg9j4jazsy2ynklsl-ccextractor-0.94-unstable-2024-08-12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4jrnx8i8yprzprqbrz02w18g5d3df7c5-ccextractor-0.94-unstable-2024-08-12
       Last 25 log lines:
       > test decoder::service_decoder::test::test_process_character ... ok
       > test decoder::service_decoder::test::test_handle_set_window_attributes ... ok
       > test decoder::service_decoder::test::test_is_window_overlapping ... ok
       > test decoder::service_decoder::test::test_has_visible_windows ... ok
       >
       > thread 'decoder::test::test_process_cc_data' panicked at src/decoder/mod.rs:44:31:
       > null pointer dereference occurred
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > thread caused non-unwinding panic. aborting.
       > error: test failed, to rerun pass `--lib`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/src/rust/target/debug/deps/ccx_rust-74467c36c243247b` (signal: 6, SIGABRT: process abort signal)
       >
       >
       > 0% tests passed, 1 tests failed out of 1
       >
       > Total Test time (real) =   9.57 sec
       >
       > The following tests FAILED:
       >           1 - ccx_rust_test (Failed)
       > Errors while running CTest
       > FAILED: CMakeFiles/test.util
       > cd /build/source/build && /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/bin/ctest --force-new-ctest-process --verbose
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/8z6xs2yhqfxhlhjcg9j4jazsy2ynklsl-ccextractor-0.94-unstable-2024-08-12.drv
```

### Additional context

This also fails on stable

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.20250602.10d7f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.5.2) 2.28.3`
 - channels(aidenn): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source`

### Notify maintainers

@emilazy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414092
