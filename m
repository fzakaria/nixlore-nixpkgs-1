From: "Syntac" <Syntac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gaphor: freezes because of dependency version mismatch
Date: Thu, 03 Jul 2025 01:33:23 +0000
Message-ID: <421953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421953
X-GitHub-Login: Syntac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After launching gaphor and clicking on any of the options under "Create New Model" (e.g. "Generic"), gaphor freezes.
The log shows " ModuleNotFoundError: No module named 'gaphas.decorators' ".

The cause is a version mismatch.
The gaphor version in nixpkgs [is 3.0.0](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/tools/misc/gaphor/default.nix), which [requires gaphas version <5.0](https://github.com/gaphor/gaphor/blob/3.0.0/pyproject.toml).
The gaphas version in nixpkgs [is 5.0.3](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/python-modules/gaphas/default.nix).

gaphas.decorators was [removed in version 5.0.0](https://github.com/gaphor/gaphas/releases/tag/5.0.0).

Note: The issue is fixed on nixos-unstable, since it uses gaphor 3.1.0 which is compatible with gaphas 5.0.0.

### Steps to reproduce

run
`nix-shell -p gaphor`
`gaphor`
then click on "Generic" under "Create New Model"

### Expected behaviour

Gaphor should not freeze when creating a new model.

### Screenshots

_No response_

### Relevant log output
```console
File "/nix/store/fmkh4awi32zg6ngv2m0hxxfvkqv3s5wj-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/modelmerge/editor.py", line 3, in <module>
    from gaphas.decorators import nonrecursive
ModuleNotFoundError: No module named 'gaphas.decorators'
```
### Additional context

Also mentioned as a comment here #291281 , however the ticket is for a different issue

On a personal note: I wasn't sure if I should create the issue since it seems fixed on the unstable branch, but decided to do it anyway, if only for other people with the same issue to find it. This is my first bug report, apologies in case of any mistakes on my part.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802746.7282cb574e06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/5xmkn8kbn69nrxsk9qk85kp00mhkjx8k-nixos-25.05.802746.7282cb574e06/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421953
