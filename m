From: "TouriM" <TouriM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruff 0.9.2: Build fails during checkPhase
Date: Mon, 20 Jan 2025 12:09:00 +0000
Message-ID: <375305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375305
X-GitHub-Login: TouriM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When building ruff 0.9.2 the build fails during checkPhase with:

```
Running tests/fixtures/main.rs (target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8)
error: unexpected argument '--skip=added_package' found
```
This is part of the ```ruff_annotate_snippets``` test.

I believe that this is "Darwin" only problem, as '--skip=added_package' is only set on Darwin. I also noticed that the two Darwin specific Tests are still queued (for the past 3 days):
https://github.com/NixOS/nixpkgs/runs/35724914850
OfBorg / ruff, ruff.passthru.tests on x86_64-darwin
OfBorg / ruff, ruff.passthru.tests on aarch64-darwin

### Steps to reproduce

Just add the pkgs.ruff to Darwin setup.

### Expected behaviour

ruff should build 

### Screenshots

_No response_

### Relevant log output

```console
error: unexpected argument '--skip=added_package' found

Usage: fixtures-e8e11b634bb8a8d8 [OPTIONS] [FILTER]

For more information, try '--help'.
error: test failed, to rerun pass `-p ruff_annotate_snippets --test fixtures`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-ruff-0.9.2.drv-0/source/target/aarch64-apple-darwin/debug/deps/fixtures-e8e11b634bb8a8d8 --test-threads=14 -- --test-threads=14 --skip=added_package --s
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/gsglmw72a60s328zs3n32i2s5q9yadxb-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@figsoda 
@GaetanLepage 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375305
