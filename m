From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] coq-modules: avoid top-level `with ...;` expressions
Date: Mon, 25 Mar 2024 20:51:56 +0000
Message-ID: <299010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299010
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). This is a pure refactor: there is no functional change contained in this PR.

Several of the packages asked for `recurseIntoAttrs` to be injected, but didn't actually use it. I removed those.

There are no rebuilds when I run `nixpkgs-review rev HEAD`, so I've targeted master with this PR.

- #208242

## Things done

- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299010
base-commit: 5ef104ab485523f3cb2665a068b6462dd4122521
