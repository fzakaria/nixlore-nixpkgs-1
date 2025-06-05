From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust: cargo config generated with two target entries when cross compiling
Date: Thu, 05 Jun 2025 08:04:11 +0000
Message-ID: <414163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414163
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When cross-compiling with specific conditions, rust package build fails. For example, when building static aarch64-darwin:

```
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
error: could not load Cargo configuration

Caused by:
  could not parse TOML configuration in `/private/tmp/drv/.cargo/config.toml`

Caused by:
  TOML parse error at line 8, column 1
    |
  8 | [target."aarch64-apple-darwin"]
    | ^
  invalid table header
  duplicate key `aarch64-apple-darwin` in table `target`
```

I believe the culprit is the following host vs target comparison:

https://github.com/NixOS/nixpkgs/blob/04e142553c4f4c92ba290155931660e6da66bca8/pkgs/build-support/rust/hooks/default.nix#L109

For example, when building a static aarch64-darwin, `hostPlatform.config` and `targetPlatform.config` are different, but their respective `rustcTarget` are the same which leads to the duplicate key error above.

I will try to adjust the condition and propose a PR. (EDIT: #414166)

### Steps to reproduce

Build any static rust package from aarch64-darwin.

### Expected behaviour

Only one target entry should be generated in the cargo config file.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

```toml
# content of faulty .cargo/config.toml:

[source.crates-io]
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "cargo-vendor-dir"
    [target."aarch64-apple-darwin"]
"linker" = "/nix/store/jxzvbiblg4slr5pk2h7hi08gvklln9p4-aarch64-apple-darwin-clang-wrapper-19.1.7/bin/aarch64-apple-darwin-cc"
[target."aarch64-apple-darwin"]
"linker" = "/nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/cc"
"rustflags" = [ "-C", "target-feature=+crt-static" ]
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/dzwwydggypqg4p8r6if5zdaqyzhsxjkd-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/414163
