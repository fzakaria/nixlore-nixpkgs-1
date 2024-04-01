From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openafs: avoid top-level `with` statement
Date: Mon, 01 Apr 2024 15:18:22 +0000
Message-ID: <300719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is #208242. This is a pure refactor: there is no functional change contained in this PR.

To find the symbols exported from `srcs.nix`, I ran the following command:

```
nix-instantiate --json --strict --eval --expr 'let srcs = import pkgs/servers/openafs/1.8/srcs.nix { fetchurl = pkgs.fetchurl; }; pkgs = import ./. { }; in builtins.attrNames srcs' | jq -r '.[]' 
```

When I ran `nixpkgs-review rev HEAD`, no packages need to be rebuilt.

## Things done

- [x] `nixpkgs-review rev HEAD`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300719
base-commit: 8ee944ab07b6ae70c932b16152c45d9064a80776
