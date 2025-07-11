From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Fri, 11 Jul 2025 14:35:47 +0000
Message-ID: <424336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain circumstances, Git will munge line endings when it checks out and commits files.  This can result in difficult-to-debug errors when files are changed when they're checked out.  To avoid that problem, set .gitattributes such that Git will always use LF line endings for files it detects as text files.

*.diff and *.patch files are excluded, as committed patch files may need to patch upstream source code that intentionally uses CRLF line endings.

For the few other files that have been committed with CRLF line endings, normalise them to LF for consistency, having confirmed with `nixpkgs-review` that this doesn't result in any new build failures. (Although #424329 removes those few remaining files anyway...)

Fixes #423762.

## Things done

- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424336
base-commit: 92efecab2d92fbe6433a44df9d04b5b4465becb1
