From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] php84Extensions.decimal: init at 1.5.0
Date: Sat, 01 Feb 2025 15:49:02 +0000
Message-ID: <378564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378564
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, folks. This is my first Nixpkgs PR, so please be gentle! This was instigated by @jtojnar [over at the Discourse](https://discourse.nixos.org/t/building-decimal-php-extension-pecl/59487/4). Hopefully I did stuff right?

This is a PHP extension that offers “Arbitrary-precision decimal arithmetic”. Here's an example of its use in PHP code:
```php
<?php
use Decimal\Decimal;
print_r((new Decimal("3"))->div("2.1")->toString());
//-> 1.428571428571428571428571429
```
The repo for this extension is not well tagged nor does it have a changelog, so I didn't add links to it, but here it is: https://github.com/php-decimal/php-decimal

Depends on the JSON extension, which was included in PHP starting from version 8, so it's added if building for an older PHP. See: https://www.php.net/manual/en/json.installation.php

Below is a readymade flake shell to try out a version of PHP with this extension integrated. It can be used to run the above code, if it was in a file called `test.php`, as follows: `nix develop --command bash -c 'php test.php'`.
```nix
{
  inputs = {
    nixpkgs.url = "github:agj/nixpkgs/add-pecl-decimal";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {self, nixpkgs, flake-utils}:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {system = system;};
      in {
        devShell = pkgs.mkShell {
          buildInputs = [
            (pkgs.php.buildEnv {
              extensions = {all, enabled}: enabled ++ [all.decimal];
            })
          ];
        };
      }
    );
}
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378564
base-commit: d38a73edb8c21b060aee891da1ab3e2cd9282661
