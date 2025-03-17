From: "bndlfm" <bndlfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-rs: Cannot find Git revision
Date: Mon, 17 Mar 2025 12:03:58 +0000
Message-ID: <390652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390652
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Can't find the correct pipewire revision / url since freedesktop is changing hosts
 ```
building the system configuration...
warning: Git tree '/home/neko/.nixcfg' is dirty
fatal: unable to access 'https://gitlab.freedesktop.org/pipewire/pipewire-rs.git/': The requested URL returned error: 503
error:
       … while calling the 'head' builtin
         at /nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Cannot find Git revision 'fd3d8f7861a29c2eeaa4c393402e013578bb36d9' in ref 'refs/heads/main' of repository 'https://gitlab.freedesktop.org/pipewire/pipewire-rs.git'! Please make sure that the rev exists on the ref you've specified or add allRefs = true; to fetchGit.

```

### Steps to reproduce

 > sudo nixos-rebuild build --upgrade --impure --flake ~/.nixcfg/

### Expected behaviour

Should pull pipewire-rs and build.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: ignoring substitute for '/nix/store/5fy7sqf7zpi84wy2nbq3ijwlih085psh-stdenv-linux' from 'https://cache.nixos.org', as it's not signed by any of the keys in 'trusted-public-keys'
building '/nix/store/kkb2fs6jhnjlkavy7jllwix50az0vppq-stdenv-linux.drv'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390652
