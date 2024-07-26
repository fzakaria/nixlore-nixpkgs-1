From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 04:48:28 +0000
Message-ID: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

CC @inclyc @Sigmanificient (I saw you were working on such clean-ups) @rhendric (https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-2232074936)

Here is an example test: https://github.com/Aleksanaa/nixpkgs/pull/1/files

This check will fail on:

1. Parsing error (Thanks to the recursive decent parser, it is possible to get better error reporting than nix itself) https://github.com/nix-community/nixd/tree/main/libnixf#background--motivation
2. Unused variables (function arguments, variable definition, unused `rec`, `with`, etc). This addresses https://github.com/NixOS/nixpkgs/issues/313981
3. Escaping `with` (reference variables outside of `with` expression). This also partially addresses https://github.com/NixOS/nixpkgs/issues/208242

It uses `nixf-tidy` in `nixf` package. The json output is processed by `jq` to form [GitHub workflow message](https://docs.github.com/en/actions/using-workflows/workflow-commands-for-github-actions#setting-an-error-message)s, which will be rendered in PR's 'Files changed' overview.

Like the workflow of nixfmt check, this workflow only fails when regression occurs (that is, the old file has no errors, but errors occur after the change; or the new file has errors). This is to avoid some larger files that cannot pass nixf-tidy (such as all-packages.nix). A feature that filters errors based on the lines affected (in git diff) may be implemented, but may require nixf improvements and more testing to work well.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330066
base-commit: b250bc0454a64962c6b34d152961d1546ac4218d
