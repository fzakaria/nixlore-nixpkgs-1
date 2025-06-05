From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: doesn't work for some options
Date: Thu, 05 Jun 2025 04:05:19 +0000
Message-ID: <414131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414131
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It doesn't work for some options like for eg. its own module definition

```console
$ nixos-option system.tools.nixos-option.enable
error:
       … while calling the 'throw' builtin
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:161:3:
          160| if !lib.hasAttrByPath path' nixos.config then
          161|   throw "Couldn't resolve config path '${lib.showOption path'}'"
             |   ^
          162| else

       error: Couldn't resolve config path 'system.tools.nixos-option.enable'
$ nixos-option nix.optimise.automatic
Value:
  false

Default:
  false

Type:
  boolean

Description:
  Automatically run the nix store optimiser at a specific time.

Declared by:
  /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/nixos/modules/services/misc/nix-optimise.nix

Defined by:
  /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/nixos/modules/services/misc/nix-optimise.nix
```

### Steps to reproduce

```shell
nix run nixpkgs#nixos-option system.tools.nixos-option.enable
```

### Expected behaviour

should work ideally

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`



### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414131
