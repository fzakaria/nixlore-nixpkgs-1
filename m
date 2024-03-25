From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Mon, 25 Mar 2024 21:10:58 +0000
Message-ID: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is #208242. This is a pure refactor: there is no functional change contained in this PR.

I used the refactor strategy that looks for the uses of names [coming from `lib`, `pkgs`, and `haskellLib`](https://gist.github.com/philiptaron/04326000d5ff20cb72c2805efd09701c).

<del>Following advice, I also preferred to inherit names from `lib` instead of `builtins` where there was a choice. I also preferred to inherit from `lib` in one place, rather than to have a mixture of `lib.thing`, `pkgs.lib.thing`, and `inherit (lib) thing`. **I can revert these changes if you all feel them to be net-negative.**</del> I have reverted them.

<del>There are no rebuilds when I run `nixpkgs-review rev HEAD`, so I've targeted master with this PR.</del> @maralorn asked me to target `haskell-updates`, so I have done so.

On a personal note, I don't particularly like the long list of inherited names in (say) `configuration-common.nix` but I think it's better than a top-level with statement.

## Things done

- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299015
base-commit: 574f1a6205e63e9870c6e6132c393f9082d58d2a
