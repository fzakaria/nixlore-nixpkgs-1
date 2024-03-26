From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Tue, 26 Mar 2024 16:21:26 +0000
Message-ID: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is #208242. This is a pure refactor: there is no functional change contained in this PR.

I tried out the other strategy of replacing top-level with in this PR. If symbol `foo` was pulled implicitly from attrset `pkgs`, I replaced `foo` with `pkgs.foo`. Prior to this change, this file was a mix of both styles (`foo` and `pkgs.foo`), and now it's just one.

There are no rebuilds when I run `nixpkgs-review rev HEAD`, so I've targeted master with this PR.

## Things done

- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299241
base-commit: fd84c1ff8937685294342c57a656a7066800d01c
