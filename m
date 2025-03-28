From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.plugins.addPlugins
Date: Fri, 28 Mar 2025 18:14:11 +0000
Message-ID: <394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394070
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

1. Have the following in your `systemPackages` or `home.packages` (when using home-manager):
```nix
(pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community ["github-copilot"])
```
2. `sudo nixos-rebuild switch`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-thiago.serviceConfig':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/home-manager/nixos':

       … while evaluating the option `home-manager.users.thiago.home.activation.installPackages.data':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/home-manager/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Jetbrains IDEs with build 243.25659.59 are not in nixpkgs. Try update_plugins.py with --with-build?
```

### Additional context

Issue https://github.com/NixOS/nixpkgs/issues/366062 is happening again, but just with idea-ultimate. With idea-community, everything works correctly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.716288.d02d88f8de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@theCapypara 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394070
