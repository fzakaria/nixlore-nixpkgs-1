From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Avoid top-level `with ...;` in `pkgs/development/ruby-modules`
Date: Tue, 26 Mar 2024 01:15:21 +0000
Message-ID: <299057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299057
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is #208242. This is a pure refactor: there is no functional change contained in this PR.

I ran this command to get the symbols from functions.nix:

```
nix-instantiate --json --strict --eval --expr 'let lib = import pkgs/development/ruby-modules/bundled-common/functions.nix { lib = import lib/default.nix; gemConfig = (import ./. { }).defaultGemConfig; }; in builtins.attrNames lib' | jq -r '.[]'
```

There are no rebuilds when I run `nixpkgs-review rev HEAD`, so I've targeted master with this PR.

## Things done

- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299057
base-commit: 67431bcf1b8c6e378c55ff12408ac36e75dda485
