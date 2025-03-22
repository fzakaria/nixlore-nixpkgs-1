From: "SpidFightFR" <SpidFightFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgbm: "undefined variable libgbm" after a nix flake update
Date: Sat, 22 Mar 2025 09:44:14 +0000
Message-ID: <392049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392049
X-GitHub-Login: SpidFightFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I ran a nix flake update on my system this morning, just to see that it now refuses to build:



### Steps to reproduce

1) `nix flake update`
2) `sudo nixos-rebuild build --flake .`

### Expected behaviour

It should build, i assume libgbm is linked to mesa...?

### Screenshots

_No response_

### Relevant log output

```console
warning: Git tree '/home/spid/Téléchargements/gitclones/vs-flakes-production' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-spid.serviceConfig':

       … while evaluating definitions from `/nix/store/b14bsz5z288ycfy29y17dvfb4kq66a6r-source/hosts/modules/users.nix':

       … while evaluating the option `home-manager.users.spid.home.file."/home/spid/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       … while evaluating definitions from `/nix/store/m7snw2xbfxcixggpijla0kpixbslb5cg-source/modules/files.nix':

       … while evaluating the option `home-manager.users.spid.home.file."/home/spid/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/m7snw2xbfxcixggpijla0kpixbslb5cg-source/modules/misc/xdg.nix':

       … while evaluating the option `home-manager.users.spid.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/m7snw2xbfxcixggpijla0kpixbslb5cg-source/modules/misc/fontconfig.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'libgbm'
       at /nix/store/4falq6wvp826qjfa001z9zrkyfpdbqkf-source/flake.nix:43:11:
           42|           libva
           43|           libgbm
             |           ^
           44|           vulkan-loader
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250307.20755fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/l75sdw6vydkwaa6cfrf33h2pnzikpxm8-source`


### Notify maintainers

@K900 @primeos 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392049
