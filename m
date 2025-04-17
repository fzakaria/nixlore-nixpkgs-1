From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: creates separate vendor directory per hostPlatform
Date: Thu, 17 Apr 2025 16:51:07 +0000
Message-ID: <399518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399518
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When building the same package for native and cross, two identical `${pname}-${version}-vendor` directories are created.
They have the same contents according to `nix hash path`.
Since they are based on the same FOD they should always be identical, right? So it should be possible to use the same for both?

### Steps to reproduce

Build `{,pkgsCross.aarch64-multiplatform.}python312Packages.symbolic`, or any other package using `rustPlatform.fetchCargoVendor` (I am not sure whether the issue affects `cargoHash =` uses).

### Expected behaviour

Only one vendor directory should be created.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

x64 Linux

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399518
