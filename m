From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Sat, 09 Nov 2024 23:12:12 +0000
Message-ID: <354874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**_Suggestions for how to better implement the functionality or what else to
name the function are welcome. If there is already an existing solution for this
use case that I've missed, please do let me know. If anything at all is missing or out of place, do mention, since this is my first time contributing to `lib`. Please do make sure to read [Points of Consideration](#points-of-consideration) down below. Many thanks._**

> `lib.attrsets.flattenAttrs`: Flatten an attribute set to the bottom name and
> value pairs as one singular final attribute set, stripping everything else
> above.
>
> In a few words, this does what `lib.lists.flatten` does, but for attribute
> sets, rather than lists.

Attribute sets are useful for structuring code, with attribute names serving as
labels, rather than relying on comments.

One example would be when working defining `environment.shellAliases.`
```nix
environment.shellAliases =
  let
    aliases = {
      fd.f = "fd --hidden --no-ignore";

      lsd = {
        ls = {
          lc = "lsd --almost-all";

          lci = "lsd --almost-all --inode";

          lac = "lsd --all";
          lca = "lsd --all";

        };
        tree = {
          tc = "lsd --almost-all --ignore-glob .git --tree";

          tcd = "lsd --almost-all --ignore-glob .git --tree --depth";

          tci = "lsd --all --ignore-glob .git --inode --tree";
          tic = "lsd --all --ignore-glob .git --inode --tree";

          tcid = "lsd --all --ignore-glob .git --inode --tree --depth";
          ticd = "lsd --all --ignore-glob .git --inode --tree --depth";
        };
      };

      ripgrep = {
        r = "rg --glob='!.git'";
        rh = "rg --glob='!.git' --hidden";
        rhn = "rg --glob='!.git' --hidden --no-ignore";
        rhnn = "rg --hidden --no-ignore";
      };
    };
  in
    flattenAttrs aliases;
```
Here, the aliases are categorized by the binary that is being aliased. The `lsd`
set also has another subsection layer for `ls` and `tree`. Comments could be
used, but an in-code approach is better, especially when the attribute set is
large and not just a brief example like what is shown here. This allows for
inspection using Nix directly along with any other transformations that are
desired.

`environment.shellAliases` only takes one attribute set with direct string
name-value pairs. `flattenAttrs` will strip the "labels" and return only the
bottom level across the passed attribute set, being equivalent to:
```nix
environment.shellAliases = {
  # fd
  f = "fd --hidden --no-ignore";

  # lsd - ls
  lc = "lsd --almost-all";

  lci = "lsd --almost-all --inode";

  lac = "lsd --all";
  lca = "lsd --all";

  # lsd - tree
  tc = "lsd --almost-all --ignore-glob .git --tree";

  tcd = "lsd --almost-all --ignore-glob .git --tree --depth";

  tci = "lsd --all --ignore-glob .git --inode --tree";
  tic = "lsd --all --ignore-glob .git --inode --tree";

  tcid = "lsd --all --ignore-glob .git --inode --tree --depth";
  ticd = "lsd --all --ignore-glob .git --inode --tree --depth";

  # ripgrep
  r = "rg --glob='!.git'";
  rh = "rg --glob='!.git' --hidden";
  rhn = "rg --glob='!.git' --hidden --no-ignore";
  rhnn = "rg --hidden --no-ignore";
};
```
This brings the usefulness of `lib.lists.flatten` to attribute sets. This
doesn't conflict with nor modify any existing implementations, this is an
addition, so this change should be safe.

### Points of Consideration
If there are duplicate names in the flattened attribute set, values will be lost since the last added value is favoured when merging the `acc` attribute set with `x`. Whatever is in `x` will override what was in `acc`. I'm not sure what the recommendation for handling this would be. Should the function be modified to compensate for this? Should unique values be enforced? Should the later added values have the name modified to preserve all additions? Should these possible variations be split into other function variations? Is a simple warning in the function definition documentation/comment to make known this behaviour sufficient generally?

I'm not sure what the best practice would be for handing this. Suggestions for ensuring this is implemented correctly in line with common practices and behaviour that other library functions follow are greatly appreciated. Particularly, since I am still new to the Nix ecosystem.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See
  [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
    (look inside
    [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or
    [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in
    [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or
    [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are
    [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package)
    to the relevant packages
- [x] Tested compilation of all packages that depend on this change using
      `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all
      changes have to be committed, also see
      [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in
      `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md)
  (or backporting
  [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md)
  and
  [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md)
  Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or
        breaking
  - [ ] (Module updates) Added a release notes entry if the change is
        significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS
        module
  - [x]  Added a line mentioning the function addition to `lib.attrsets`
- [x] Fits
      [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]:
  https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]:
  https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354874
base-commit: 19dc44bb75f28bcd2812ce82a299116e648ab535
