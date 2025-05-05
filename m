From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "labels: add backport label for automatic browser updates"
Date: Mon, 05 May 2025 15:57:24 +0000
Message-ID: <404405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 189dd476d41f5677e4538526577e72a76a2701c3.

Unfortunately this doesn't work. The actions/labeler action is not flexible enough. The two top-level items are always joined with AND, thus only PRs which are both (1) an automated update of a browser and (2) touch the `.github/workflows` or `ci/**` files will get the backport label. So.. essentially that disables the rule.

Reverting, so that CI-related PRs are again marked for backport. Will think about how to do this for the browser updates eventually.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404405
base-commit: 137e7a2d90bd6567fddc39deb2dfc0714825595f
