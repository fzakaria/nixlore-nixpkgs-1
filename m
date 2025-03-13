From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/programs/bash: nixpkgs/master build failed after 682a80b
Date: Thu, 13 Mar 2025 16:53:55 +0000
Message-ID: <389551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389551
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

       error: A definition for option `programs.bash.lsColorsFile' is not of type `absolute path'. Definition values:
       - In `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/programs/bash/ls-colors.nix': ""

### Steps to reproduce

nixos-rebuild with master branch

### Expected behaviour

no failures

### Screenshots

_No response_

### Relevant log output

```console
$ nix --extra-experimental-features nix-command flakes build .#nixosConfigurations."a7".config.system.build.toplevel -v --keep-going --keep-failed --out-link /tmp/nixos-rebuild.OiKaVv/result
error:
       … while calling the 'head' builtin
         at /nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.bashrc.source':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.bashrc.text':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/programs/bash/bash.nix':

       … while evaluating the option `programs.bash.interactiveShellInit':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/programs/bash/bash.nix':

       … while evaluating the option `programs.bash.promptPluginInit':

       … while evaluating definitions from `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/programs/bash/ls-colors.nix':

       … while evaluating the option `programs.bash.lsColorsFile':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `programs.bash.lsColorsFile' is not of type `absolute path'. Definition values:
       - In `/nix/store/51pr7vivx9hgfbqn9i8zrarnk5208p4z-source/nixos/modules/programs/bash/ls-colors.nix': ""
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250313.ae32a3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/1n24cv0r516jkn7d5hp6vk0fbrwd5mhx-source`


### Notify maintainers

@JohnRTitor @polyfloyd 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389551
