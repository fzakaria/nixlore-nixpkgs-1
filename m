From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Sun, 04 May 2025 21:16:59 +0000
Message-ID: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

once services.k3s.enable = true; has been set and deployed, there is no way to "go back", ie one cannot specify options for the module to conveiently "uninstall" k3s, containerd, and all runtime artfacts.

This could be solved by setting `--data-dir`, and then having an option like `enabled=true; clean=true;` that would delete it. 

Currently, the module provides an implicit false promise that like every other module, disabling it makes it such that it was never installed. This affects redeployment in the future and leaves non-store non-GC "garbage" left behind. 


### Steps to reproduce

Enable the module, apply, then disable/remove module mention from configs.

### Expected behaviour

There should be a way to cleanly or somewhat idiomatically erase the existence of this module like every other.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250502.bf3287d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@NixOS/k3s 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404216
