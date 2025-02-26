From: "OliverGeneser" <OliverGeneser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Tailspin
Date: Wed, 26 Feb 2025 11:51:46 +0000
Message-ID: <385232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385232
X-GitHub-Login: OliverGeneser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- Add tailspin as a package
- Rebuild system

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290555737

### Relevant log output

```console
error: builder for '/nix/store/szwl2jbbz20wlpw16fqvwfp12xw8r34n-tailspin-4.0.0.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling rand v0.8.5
       >    Compiling linemux v0.3.0
       >    Compiling serde_spanned v0.6.8
       >    Compiling toml_datetime v0.6.8
       >    Compiling toml_edit v0.22.22
       >    Compiling inlet_manifold v0.1.2
       >    Compiling toml v0.8.19
       >    Compiling tailspin v4.0.0 (/build/source)
       >     Finished `dev` profile [unoptimized + debuginfo] target(s) in 10.21s
       > test test_binary_with_various_inputs ... FAILED
       >
       > failures:
       >
       > ---- test_binary_with_various_inputs stdout ----
       > thread 'test_binary_with_various_inputs' panicked at tests/utils.rs:19:10:
       > Failed to spawn child process: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     test_binary_with_various_inputs
       >
       > test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.23s
       >
       > error: test failed, to rerun pass `--test integration_tests`
       For full logs, run 'nix log /nix/store/szwl2jbbz20wlpw16fqvwfp12xw8r34n-tailspin-4.0.0.drv'.
```

### Additional context

Failed before https://github.com/NixOS/nixpkgs/pull/353457

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@dit7ya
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385232
