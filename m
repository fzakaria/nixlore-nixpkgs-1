From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-secrets: zxcvbn-rs-py-0.2.0 not supported for interpreter python3.13
Date: Tue, 24 Jun 2025 12:58:59 +0000
Message-ID: <419558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419558
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Recently I launched `nixos-rebuild` with `--upgrade-all` option and it failed with this error
```
error:
       … while calling the 'head' builtin
         at /nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: zxcvbn-rs-py-0.2.0 not supported for interpreter python3.13
Command '['nix-build', '<nixpkgs/nixos>', '--attr', 'config.system.build.toplevel', '--no-out-link']' returned non-zero exit status 1
```
First, the gnome-secrets package was inside home-manager configuration, then I moved it to systemPackages and still the issue is present. Looking at the dependencies, I figured out it is gnome-secrets build failing and surely, after deleting it the rebuild succeeds.

### Steps to reproduce

Add `gnome-secrets` to systemPackages and rebuild system

### Expected behaviour

gnome-secrets builds successfully

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11pre819493.4206c4cb5675`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos`

### Notify maintainers

@mvnetbiz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419558
