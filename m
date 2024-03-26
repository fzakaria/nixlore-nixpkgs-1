From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: changelog targeting contributors
Date: Tue, 26 Mar 2024 17:28:44 +0000
Message-ID: <299255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

People often propose modifications to the package and module structure and contribution guidelines. However, even if such a proposal is adopted, many contributors still won't know about it until some committers keep mentioning changes to them. Some major changes have corresponding RFCs, which is better in this case. Otherwise, we often need to explain it repeatedly.

Here are some historical or ongoing modifications that might fall into this category:

> NOTE: This is not a reliable source. This is just a list of things that I remembered. If you want to know the progress of these changes, please search the relevant issues yourself.

1. Enforcing `by-name` directory structure for new packages
2. Manually adding `mainProgram` in `meta` field
3. Discouraging nested and toplevel `with`, especially `meta = with lib; {` which was written in nearly every package
4. Advocating `mkDerivation (finalAttrs: {` instead of `mkDerivation rec {`
5. Using `pyproject` instead of `format` in python packaging
6. Advocating `fetchpatch2` instead of `fetchpatch` (?)
7. Adding `strictDeps = true;` where possible (Seems not continued?)

## Proposal

1. After a proposal is fully discussed and consensus is reached, add an explanation about the content of the modification, the reason, possible regression and workarounds, and the planned treatment of existing packages/modules in the changelog. Each piece of content should still be sorted by the time when the PR that modified the changelog was proposed.

2. Remind all contributors in the PR template that they should check out the changelog regularly.

3. Adding the changelog should indicate that the modification proposal has been approved. Before this, we should not do treewide modifications to packages/modules, modify the documentation, or request related changes to other people's PRs. However, the process of modifying the basic building functions and documentation can be completed at the same time as the process of modifying the changelog.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/299255
