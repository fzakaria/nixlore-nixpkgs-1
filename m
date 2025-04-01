From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixfmt-tree: fails to format after overriding
Date: Tue, 01 Apr 2025 00:24:21 +0000
Message-ID: <395045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395045
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When overriding the package it fails to format the current flake, however the behavior is different depending on the Nix version used. On Nix 2.24 it fails with `Error: path . not inside the tree root /nix/store`. On Nix 2.25 it tries to format all of the store and doesn't format the current flake, the log below is tail of what it prints (the entire log was 1173505 lines long).

### Steps to reproduce

run one of the following on the flake below
```sh
nix-shell -p nixVersions.nix_2_24 --run "nix fmt"
nix-shell -p nixVersions.nix_2_25 --run "nix fmt"
```
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      forEachPkgs =
        f:
        nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (system: f nixpkgs.legacyPackages.${system});
    in
    {
      formatter = forEachPkgs (
        pkgs:
        pkgs.nixfmt-tree.override {
          settings.programs.nixfmt.width = 80;
        }
      );
    };
}
```

### Expected behaviour

just format the current flake (same as nixfmt-tree without overriding)

### Screenshots

_No response_

### Relevant log output

```console
WARN no formatter for path: zzwd12z4736rpp7pvsvlsszbkz9kc9ad-sonnet-6.12.0/share/qlogging-categories6/sonnet.categories
WARN no formatter for path: zzwd12z4736rpp7pvsvlsszbkz9kc9ad-sonnet-6.12.0/share/qlogging-categories6/sonnet.renamecategories
WARN no formatter for path: zzx1yqrq2bpy6xlc97rz4f6c8m066a3c-make-shell-wrapper-hook.drv
WARN no formatter for path: zzx7baprr48cxxk4mkgsci5k8h75n7j9-optparse-applicative-0.18.1.0.drv
WARN no formatter for path: zzyrv12vwpdfrz5whc1lk3yybi9xynrf-vimplugin-treesitter-grammar-lalrpop.drv
WARN no formatter for path: zzyzry2paydjrdkajvwwkfdsjmz94swv-python3.12-poetry-core-2.1.1.drv
WARN no formatter for path: zzz3214nwv604gyd2w42ahlr3kxfcsnp-cryptsetup-askpass.drv
traversed 1173500 files
emitted 0 files for processing
formatted 0 files (0 changed) in 8.119s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`

### Notify maintainers

@NixOS/nix-formatting 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395045
