From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 07:03:45 +0000
Message-ID: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The documentation for `meta.mainProgram` says: "must be set when appropriate".

https://github.com/NixOS/nixpkgs/blob/5223d1f86aab688bf05c6069b87be5f662d84eac/pkgs/README.md?plain=1#L387

What does it mean for `meta.mainProgram` to "be appropriate"?

## Proposal

My guess is that `meta.mainProgram` is "appropriate" in one of the two cases:

- When the main binary exposed by the package is different than the attribute name in Nixpkgs.

    For instance, the Nixpkgs attribute `ripgrep` exposes a main binary `rg`, so it should definitely have `meta.mainProgram = "rg"`.

- For _any package_ that exposes a "main" binary.

    In this case, even a package like `xterm` (which is a top-level attribute in Nixpkgs called `xterm`), would also be required to set `meta.mainProgram = "xterm"`.

(The inverse question would be, are packages required to set `meta.mainProgram` when the attribute name in Nixpkgs is the same as the main binary name?  If so, this requirement should be clearly documented in the above README.)

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates (I only sort of did this.  It is hard to search for `mainProgram` without getting a bunch of irrelevant issues)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/281276
