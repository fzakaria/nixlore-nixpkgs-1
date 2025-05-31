From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nstallation-cd-graphical-calamares: plymouth errors
Date: Sat, 31 May 2025 04:16:35 +0000
Message-ID: <412565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412565
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have a [custom iso](https://github.com/NovaViper/NixConfig/blob/main/hosts/installer/config/iso.nix) I'm trying to build but I notice since [this commit](https://github.com/NovaViper/NixConfig/commit/8b8c05b) (and every subsequent nixpkg input update since), I can't build the iso image anymore. It seems to complain about an empty string from the plymouth.nix module. I've attached the log for the error.

### Steps to reproduce

1. Create an iso nix file ([mine as an example](https://github.com/NovaViper/NixConfig/blob/main/hosts/installer/config/iso.nix)), that imports `nixos/nstallation-cd-graphical-calamares.nix` ( with a gui like `-plasma6`)
2. Try to build an iso with it

### Expected behaviour

Should be able to build with no errors

### Screenshots

_No response_

### Relevant log output
```console
❯ nix build .\#nixosConfigurations.installer.config.system.build.isoImage
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-plasma6-25.11.20250523.223d529-x86_64-linux.iso'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'sources' of derivation 'nixos-plasma6-25.11.20250523.223d529-x86_64-linux.iso'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/lib/make-iso9660-image.nix:99:3:
           98|
           99|   sources = map (x: x.source) contents;
             |   ^
          100|   targets = map (x: x.target) contents;

       … while evaluating the option `isoImage.contents':

       … while evaluating definitions from `/nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/installer/cd-dvd/iso-image.nix':

       … while evaluating the option `boot.initrd.extraUtilsCommands':

       … while evaluating definitions from `/nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/system/boot/plymouth.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce null to a string: null
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250523.223d529`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412565
