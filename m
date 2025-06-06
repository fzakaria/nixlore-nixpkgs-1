From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: eval-config fails with EOF when filesystems.device is set wrongly
Date: Fri, 06 Jun 2025 08:17:51 +0000
Message-ID: <414455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414455
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Passing in malformed `fileSystems` to eval-config.nix seems to trigger the following EOF bug.

### Steps to reproduce
```nix
  nixos = import ./nixos/lib/eval-config.nix {
    modules = [
      {
        fileSystems."/" = "/dev/null"; # missing .device this was my mistake ... (but i didn't get any informative error, instead eval hangs forever)
        boot.loader.systemd-boot.enable = true;
      }
     ];
  };
```
- Evaluate 'system.build.toplevel' hangs forever

Inspecting just the `build` attribute:
```console
nix-repl> nixos.config.system.build
...
toplevel = «error: syntax error, unexpected end of file»;
...
```
### Expected behaviour

config.system.build.toplevel should throw an error: `the option fileSystems is not of type submodule. ... ` (we passed a string)

This is internally interpreted as a "module" -> import from /dev/null -> EOF ...
Where i would expect a warning somewhere, because i  really misstyped the `filesystem.device` option

### Screenshots

_No response_

### Relevant log output
```console
nix-repl> nixos.config.system.build
{
  binsh = «derivation /nix/store/fg8j7klr6mm1ki4qiq5a3fk5swp42b5f-bash-interactive-5.2p37.drv»;
  bootStage1 = «error: syntax error, unexpected end of file»;
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
«error: syntax error, unexpected end of file»;
  earlyMountScript = «derivation /nix/store/qnklppvj42pfb99m0d0q755b26k5yv19-mounts.sh.drv»;
  etc = «error: syntax error, unexpected end of file»;
  etcActivationCommands = «error: syntax error, unexpected end of file»;
  etcBasedir = «error: syntax error, unexpected end of file»;
  etcMetadataImage = «error: syntax error, unexpected end of file»;
  extraUtils = «error: syntax error, unexpected end of file»;
  fileSystems = «error: syntax error, unexpected end of file»;
  images = { ... };
  initialRamdisk = «error: syntax error, unexpected end of file»;
  initialRamdiskSecretAppender = «error: syntax error, unexpected end of file»;
  installBootLoader = «derivation /nix/store/3gz5m2qv47vz8lpm6yq7pxd42bzphlx4-install-systemd-boot.sh.drv»;
  kernel = «error: syntax error, unexpected end of file»;
  manual = { ... };
evaluation warning: Accessing nixos-enter through `config.system.build` is deprecated, use `pkgs.nixos-enter` instead.
«derivation /nix/store/yffw0xf19bd5wylzl6gj1iwyygl8pp6p-nixos-enter.drv»;
  nixos-generate-config = «derivation /nix/store/991r3plz8l51nn33a3xs93d3xnx19v2g-nixos-generate-config.drv»;
  nixos-install = «derivation /nix/store/spwdfra3f5ziwc2h3vzdw10q3bb9ji20-nixos-install.drv»;
evaluation warning: Accessing nixos-option through `config.system.build` is deprecated, use `pkgs.nixos-option` instead.
«derivation /nix/store/madc1fgx1jp4sxlnwxzv6qrlwjmm6pva-nixos-option.drv»;
  nixos-rebuild = «derivation /nix/store/9gximzk1y7lm0q6dnjgarp18l6a8r9ba-nixos-rebuild.drv»;
  separateActivationScript = «error: syntax error, unexpected end of file»;
  setEnvironment = «derivation /nix/store/816cmb5rhvq1y8bbnjw4a2hvgsharrbp-set-environment.drv»;
  toplevel = «error: syntax error, unexpected end of file»;
  uki = «error: syntax error, unexpected end of file»;
  units = «error: syntax error, unexpected end of file»;
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
«derivation /nix/store/1475cwg1hwyns6xwji9gd0hdpw1abk74-nixos-vm.drv»;
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
«derivation /nix/store/l7kshlg692ks0kwjcln61kkj89yx5bcg-nixos-vm.drv»;
}
```
### Additional context
```git
commit 98ce1f5ab866f073a94bfa7b0408f83c926a6202 (HEAD, upstream/master, upstream/HEAD)
Merge: f32a1a848594 d0cbdfcb02ce
Author: Jörg Thalheim <joerg@thalheim.io>
Date:   Fri Jun 6 09:57:21 2025 +0200

    go: remove unused patch (#414438)
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.19800101.ed30f8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-22.05"`
 - channels(johannes): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/store/56m82shl5xdjl0s54licn6davvpj12as-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414455
