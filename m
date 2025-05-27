From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Tue, 27 May 2025 14:02:13 +0000
Message-ID: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not supporting file sets for fileFilter was a conscious decision when the function was introduced. The only argument in favor of that decision was future extensibility for predicate properties like `subpath` or `components`. Since those operate on the full path, not only on the filename, we could introduce a new function `pathFilter` in the future, which supports only paths, but also path-based filtering. Thus, the door is not closed for that extension.

## Things done

- [ ] Tested, as applicable:
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411409
base-commit: 76dd45a7facb6802392df9c800950b4765e7dd09
