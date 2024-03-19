From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/67] Avoid top-level `with` in `pkgs/development`
Date: Tue, 19 Mar 2024 23:07:11 +0000
Message-ID: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is #208242. This is a pure refactor: there is no functional change contained in this PR, though spot the bug fix where `libiconv` wasn't injected!

I used the refactor strategy that looks for the uses of names [coming from `lib`, `pkgs`, `python3Packages`, and more](https://gist.github.com/philiptaron/04326000d5ff20cb72c2805efd09701c).

Following advice, I also preferred to inherit names from `lib` instead of `builtins` where there was a choice. I also preferred to inherit from `lib` in one place, rather than to have a mixture of `lib.thing` and `inherit (lib) thing`.

There are no rebuilds when I run `nixpkgs-review rev HEAD`, so I've targeted master with this PR.

See also:
- https://github.com/NixOS/nixpkgs/pull/295975

Remaining top-level `with` expressions in `pkgs/development`:
```
$ rg '^with' -tnix --sort=path pkgs/development/
pkgs/development/lisp-modules-new-obsolete/shell.nix
1:with import ../../../default.nix {};

pkgs/development/lisp-modules-obsolete/shell.nix
1:with import ../../../default.nix {};

pkgs/development/lua-modules/overrides.nix
59:with prev;

pkgs/development/ocaml-modules/janestreet/0.12.nix
5:with self;

pkgs/development/ocaml-modules/janestreet/0.14.nix
8:with self;

pkgs/development/ocaml-modules/janestreet/0.15.nix
11:with self;

pkgs/development/ocaml-modules/janestreet/0.16.nix
11:with self;

pkgs/development/ocaml-modules/janestreet/default.nix
5:with self;

pkgs/development/ocaml-modules/janestreet/old.nix
27:with self;

pkgs/development/r-modules/generate-shell.nix
1:with import ../../.. {};

pkgs/development/ruby-modules/testing/tap-support.nix
1:with builtins;

pkgs/development/ruby-modules/testing/testing.nix
1:with builtins;

pkgs/development/tools/misc/travis/shell.nix
3:with import <nixpkgs> {};
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297289
base-commit: 666bb4ea052c57fcca2945cee854208d61dd2b75
