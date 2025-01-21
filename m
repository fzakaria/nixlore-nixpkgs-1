From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtorch-bin: missing aarch64-unknown-linux-gnu
Date: Tue, 21 Jan 2025 05:03:21 +0000
Message-ID: <375429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375429
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Unable to add `libtorch-bin` to my `Asahi NixOS` system.

### Steps to reproduce
```
%  NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix profile install nixpkgs#libtorch-bin --impure
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'libtorch-2.5.0'
         whose name attribute is located at /nix/store/sy5yarz13a1zqfdf375l00z6gdwfhdh1-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'src' of derivation 'libtorch-2.5.0'
         at /nix/store/sy5yarz13a1zqfdf375l00z6gdwfhdh1-source/pkgs/development/libraries/science/math/libtorch/bin.nix:33:3:
           32|
           33|   src = fetchzip srcs."${stdenv.hostPlatform.system}-${device}" or unavailable;
             |   ^
           34|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: libtorch is not available for this platform
```
### Expected behaviour

I expect it to be installed.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 25.05 (Warbler), 25.05beta738172.eb62e6aa39ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375429
