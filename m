From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: NixOS module arguments passed by default
Date: Mon, 26 Aug 2024 22:51:05 +0000
Message-ID: <337580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337580
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

NixOS modules get passed a whole lot of arguments, which they can use to access helper functions, packages, and reflect on their own. To be clear, I mean the arguments being passed as attributes in `moduleArgs`, as can be seen in that example module:
```
{ config, lib, pkgs, ... }@moduleArgs:
{
  config.services.openssh.enable = true;
}
```
In different sections of the manual, you can certainly find references to other useful arguments than the default `config`, `lib` & `pkgs`, which are most commonly used. However, if I’m not mistaken, the manual currently misses a nearly complete list of these arguments. This can lead to frustration when after working around or passing a special arg on your own, you discover that an argument with a similar (or sometimes even the same name) is already being passed.

## Proposal

Add a (semi-)complete list of these arguments (attributes of `moduleArgs`) to the manual in the section "Writing a NixOS module".
This might be just as simple as:

> In NixOS modules, you will have access to following arguments:
>
> ```nix
> {
>   config, # reflection on the whole NixOS config of the system
>   lib, # access to <nixpkgs>.lib
>   modulesPath, # path to <nixpkgs>/nixos/modules, for including / excluding upstream modules
>   pkgs, # access to packages (see search.nixos.org)
>   options, # reflection on all options
>   ... # ellipsis to ignore arguments not declared here
> }: { … }
> ```
>
> - (Optional:) You can also pass more using `specialArgs` …
> - (Optional:) More arguments might be passed in the future or for internal reasons, hence why you should add a ellipsis `...`. However, the type of internal args (i.e. which are not documented here) might be changed in the future without further notice …

The exact wordings & which arguments should be documented in the manual (and which should be considered internal) is fully up to discussion. I think adding any "canonical" list to the documentation is a big start as it should be then easier to add further arguments later on.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/337580
