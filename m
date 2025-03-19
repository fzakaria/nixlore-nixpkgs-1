From: "i-ilak" <i-ilak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangd: Missing libz.so.1 when running clangd
Date: Wed, 19 Mar 2025 18:46:40 +0000
Message-ID: <391356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391356
X-GitHub-Login: i-ilak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This issue came up when configuring nixvim. The same configuration was working until ~3 weeks.

| Field        | Description |
|--------------|-------------|
| Plugin       | lsp  |
| Nixpkgs      | nixos-unstable|
| Home Manager | 24.11-pre |

## Description
Whenever I run `nixvim` with my configuration on a C++ codebase, that starts `lsp`, I see an error of this form:
```
[ERROR][2025-03-18 15:28:34] .../vim/lsp/rpc.lua:770	"rpc"	"/nix/store/zqdqx2z1sng4yqqbwz8cga0dgwv3r37p-clang-tools-18.1.8/bin/clangd"	"stderr"	"/nix/store/zqdqx2z1sng4yqqbwz8cga0dgwv3r37p-clang-tools-18.1.8/bin/clangd: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory\n"
```
Any idea why this shared object ins not in the `LD_LIBRARY_PATH`, or symlinked to the default locations Linux expects?

### Steps to reproduce

The setup looks something like this (apologies if this is not the most minimal example, but I'm not 100% sure in which part the error happens...)
```nix
#flake.nix
nvim = nixvim'.makeNixvimWithModule {
  inherit pkgs;
  module = ./config;
};

#config/default.nix
{}:
{
  imports = [
    lsp.nix
  ];
}

#lsp.nix
{ pkgs
, ...
}: {
  plugins = {
    lsp-format = {
      enable = true;
    };
    lsp = {
      enable = true;
      servers = {
        clangd = {
          enable = true;
          package = pkgs.llvmPackages_18.clang-tools;
          cmd = [
            "clangd"
            "--offset-encoding=utf-16"
            "--background-index"
            "-j"
            "20"
            "--clang-tidy"
          ];
        };
      };
    };
  };
}
```
Which is the used like this in a configuration:
```nix
#flake.nix
{
  inputs = {
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixvim = {
      url = "github:i-ilak/nixvim-config";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  }

  outputs = {
    ...
    } @ inputs 
  : {
      homeConfigurations = {
        # some deeper nesting, but in the end
        home.packages = [
                inputs.nixvim.packages.${pkgs.system}.default
        ];
      };
    };
}
```
Regardless of `pkgs.clang-tools`, or `pkgs.llvmPackages_18.clang-tools`, the issue persists.

### Expected behaviour

For `clangd` to start normally and work.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Double checking with nixvim maintainer [here](https://github.com/nix-community/nixvim/issues/3078), indicate that this is a clangd issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/shh5sdqk4h0s482fxyyw6v5hhljapby9-source`

### Notify maintainers

@Patryk27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391356
