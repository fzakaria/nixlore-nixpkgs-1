From: "head-gardener" <head-gardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: better error message when an import is not in `args`
Date: Sun, 29 Sep 2024 20:22:16 +0000
Message-ID: <345358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345358
X-GitHub-Login: head-gardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently, trying to evaluate a module with undefined imports leads to a confusing `infinite recursion encountered`. This can happen, for example, when someone forgets to add `inputs` to `specialArgs`, and than tries to use a module from `inputs`:
```nix
example = nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [
    ({ inputs, config, ... }: {
      imports = [
        inputs.home-manager.nixosModules.home-manager
      ];
    })
  ];
};
```
## Proposal

Infinite recursion occurs when the module system tries to find missing arguments in `config._module.args`, which requires evaluating imports. I'm wondering if it's possible to catch this case and print out a better error message?

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345358
