From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: fix merging of functions
Date: Mon, 12 Aug 2024 12:06:49 +0000
Message-ID: <334120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334120
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When trying to merge to functions, the module system errors with something like:
```
error
… while calling anonymous lambda
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:122:38:
          121|     if length list == 1 then head list
          122|     else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
             |                                      ^
          123|     else if all isList list then concatLists list

       … from call site
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:122:41:
          121|     if length list == 1 then head list
          122|     else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
             |                                         ^
          123|     else if all isList list then concatLists list

       … while calling 'mergeDefaultOption'
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:119:29:
          118|
          119|   mergeDefaultOption = loc: defs:
             |                             ^
          120|     let list = getValues defs; in

       … while evaluating a branch condition
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:122:10:
          121|     if length list == 1 then head list
          122|     else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
             |          ^
          123|     else if all isList list then concatLists list
            class = "IN";
       … while calling the 'all' builtin
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:122:13:
          121|     if length list == 1 then head list
          122|     else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
             |             ^
          123|     else if all isList list then concatLists list
          };
       … while calling 'isFunction'
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/trivial.nix:339:16:
          338|   */
          339|   isFunction = f: builtins.isFunction f ||
             |                ^
          340|     (f ? __functor && isFunction (f.__functor f));
            "404.julienmalka.me" = {
       … in the left operand of the OR (||) operator
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/trivial.nix:339:41:
          338|   */
          339|   isFunction = f: builtins.isFunction f ||
             |                                         ^
          340|     (f ? __functor && isFunction (f.__functor f));
              CAA = [ ];
       … while calling the 'isFunction' builtin
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/trivial.nix:339:19:
          338|   */
          339|   isFunction = f: builtins.isFunction f ||
             |                   ^
          340|     (f ? __functor && isFunction (f.__functor f));
              MX = [ ];
       … while calling anonymous lambda
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:157:20:
          156|   */
          157|   getValues = map (x: x.value);
             |                    ^
          158|

       … while selecting an attribute
         at /nix/store/3ghy6irqjf72xmvzvi7j5amy6qp1b347-source/lib/options.nix:157:23:
          156|   */
          157|   getValues = map (x: x.value);
             |                       ^
          158|

       error: expected a set but found a string:
```
The semantics of function merging is, given parameter `x`, apply all functions to `x` and merge the results.
Looks like the current implementation of `mergeDefaultOption`  gets the value of `x`, applies the functions to `x` and then recursively calls `mergeDefaultOption`.
The problem is that `mergeDefaultOption` will try to get the value of `x` again, which is not possible.
This is my tentative to fix this, but as I am not an expert with the module system, this might be a little clumsy.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334120
base-commit: 2d8b5bc8b35dd0c61f8254ebf5102ef861ae574e
