From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deploy-rs: `--targets` broke when passing more than two target
Date: Fri, 04 Jul 2025 20:58:13 +0000
Message-ID: <422524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422524
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

regression, cannot use `--targets` to pass more than two of targets

https://github.com/serokell/deploy-rs/issues/325

### Steps to reproduce

use --targets to pass more than two of targets and get error message:
```
# deploy --targets .#{host-a,host-b}.system
error: the argument '--targets <TARGETS>' cannot be used with '[TARGET]'

Usage: deploy --targets <TARGETS> [TARGET] <EXTRA_BUILD_ARGS>...
```
### Expected behaviour

successfully pass multiple targets using `--targets`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I want to temporarily get around it by overlaying the `src` with the commit previous to `a6b0cb2c5e1c1efea2d48fdf7bb5b36b6675e40e` , but it stuck in the error message:
```
  > < version = "0.5.0"
┃        > ---
┃        > > version = "0.5.1"
┃        > 1155c1414
┃        > < checksum = "9fc79f4a1e39857fc00c3f662cbf2651c771f00e9c15fe2abc341806bd46bd71"
┃        > ---
┃        > > checksum = "09041cd90cf85f7f8b2df60c646f853b7f535ce68f85244eb6731cf89fa498ec"
┃        >
┃        > ERROR: cargoHash or cargoSha256 is out of date
┃        >
┃        > Cargo.lock is not the same in /build/deploy-rs-0-unstable-2025-06-05-vendor
┃        >
┃        > To fix the issue:
┃        > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
┃        > 2. Build the derivation and wait for it to fail with a hash mismatch
┃        > 3. Copy the "got: sha256-..." value back into the cargoHash field
┃        >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
┃        >
```
I tried setting  `cargoHash = "";` but it still produce the exact same message. I have no idea why

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34-hardened1, NixOS, 25.05 (Warbler), 25.05.20250702.34627c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`

### Notify maintainers

@teutat3s @06kellyjac @balsoft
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
GitHub: https://github.com/NixOS/nixpkgs/issues/422524
