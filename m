From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixVersions.nix_2_26: cross compilation is broken
Date: Mon, 24 Mar 2025 17:14:23 +0000
Message-ID: <392783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392783
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

There is an evaluation error when cross compiling packages: 
https://github.com/NixOS/nixpkgs/pull/388965#issuecomment-2748821563

### Steps to reproduce

```
nix-build -A pkgsCross.aarch64-multiplatform.nixVersions.latest
error:
       … while evaluating the attribute 'nix_2_26'
         at /Users/joerg/git/nixpkgs/pkgs/tools/package-management/nix/default.nix:190:3:
          189|
          190|   nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix { inherit (self.nix_2_24.meta) maintainers; });
             |   ^
          191|

       … in the left operand of the update (//) operator
         at /Users/joerg/git/nixpkgs/pkgs/tools/package-management/nix/default.nix:156:9:
          155|     # preserve old pkg, including overrideSource, etc
          156|     pkg // {
             |         ^
          157|       tests = pkg.tests or {} // tests;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute should be found

```

### Expected behaviour

nix can be cross compiled.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250317.27c813a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.27.0pre20250312_450deca`
 - nixpkgs: `/nix/store/vms778ynqvswjrl8dk8x9q4iwbdih209-source`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/392783
