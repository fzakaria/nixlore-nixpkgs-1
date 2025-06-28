From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: any package using configure fails to build with native cross compilation when linker is lld
Date: Sat, 28 Jun 2025 16:27:43 +0000
Message-ID: <420790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420790
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs-25.11pre821946 80d50fc87924

### Steps to reproduce

Try to build the following expression which uses lld as the linker with native cross copmilation.
```nix
let
  pkgs = import <nixpkgs> {
  crossSystem = { system = builtins.currentSystem; linker = "lld"; };
};
in pkgs.hello
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
The configure script fails with this message:

configure:5654: checking whether the C compiler works
configure:5676: x86_64-unknown-linux-gnu-gcc    conftest.c  >&5
collect2: fatal error: cannot find 'ld'

though x86_64-unknown-linux-gnu-ld is on the PATH when I check with `nix-shell`
```
### Additional context

cc @sternenseemann, since you suggested something like this here: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-2976458524

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250329-d169c092f-dirty
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/teo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/teo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/teo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/teo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b255vmii4ad59m1n3q7rmsk6m9yqjydm-lix-2.93.0-dev-pre20250329-d169c092f-dirty/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
### Notify maintainers

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420790
