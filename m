From: "chrillefkr" <chrillefkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kickstart: derivation doesn't produce anything, empty $out
Date: Sat, 08 Feb 2025 17:15:14 +0000
Message-ID: <380408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380408
X-GitHub-Login: chrillefkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Kickstart 0.5.0 is empty. Zero files produced by build. Version 0.4.0 has bin/kickstart.

### Steps to reproduce

Version commits found [here](https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=kickstart).

Kickstart version 0.5.0:
```console
$ nix eval nixpkgs/21808d22b1cda1898b71cf1a1beb524a97add2c4#kickstart.version
"0.5.0"
$ find "$( nix build --no-link --print-out-paths nixpkgs/21808d22b1cda1898b71cf1a1beb524a97add2c4#kickstart )"
/nix/store/187jxakvcxa9166hmwz5pnjiw126a8a2-kickstart-0.5.0
```
Kickstart version 0.4.0:
```console
$ nix eval nixpkgs/c792c60b8a97daa7efe41a6e4954497ae410e0c1#kickstart.version
"0.4.0"
$ find "$( nix build --no-link --print-out-paths nixpkgs/c792c60b8a97daa7efe41a6e4954497ae410e0c1#kickstart )"
/nix/store/2hn0636akcbwnhlc70cz9yig84ihdbcq-kickstart-0.4.0
/nix/store/2hn0636akcbwnhlc70cz9yig84ihdbcq-kickstart-0.4.0/bin
/nix/store/2hn0636akcbwnhlc70cz9yig84ihdbcq-kickstart-0.4.0/bin/kickstart
```

### Expected behaviour

There should at least be a bin/kickstart binary

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Cargo build seems to be missing `--features=cli`. Works with following overlay:
```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/21808d22b1cda1898b71cf1a1beb524a97add2c4";
    systems.url = "github:nix-systems/default";
  };
  outputs = { self, nixpkgs, systems }: {
    packages = nixpkgs.lib.genAttrs (import systems) (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ self.overlays.default ];
      };
    in {
      inherit (pkgs) kickstart;
    });
    overlays.default = final: prev: {
      kickstart = prev.kickstart.overrideAttrs (finalAttrs: previousAttrs: {
        cargoBuildFeatures = [ "cli" ];
      });
    };
  };
}
```

```console
$ nix eval .\#kickstart.version
"0.5.0"
$ find "$( nix build --no-link --print-out-paths .\#kickstart )"
/nix/store/g58i53vfv9gkc48g31l60jxyxj58yw26-kickstart-0.5.0
/nix/store/g58i53vfv9gkc48g31l60jxyxj58yw26-kickstart-0.5.0/bin
/nix/store/g58i53vfv9gkc48g31l60jxyxj58yw26-kickstart-0.5.0/bin/kickstart
```

### System metadata

- system: `"x86_64-darwin"`
 - host os: `Darwin 24.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v7xk0k2i7hpimrp6cgs1rh8iijdffb54-source`

### Notify maintainers

@gaelreyrol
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380408
