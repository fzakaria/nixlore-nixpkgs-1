From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] various: fix replaceVars with placeholder
Date: Sat, 25 Jan 2025 15:10:49 +0000
Message-ID: <376728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `replaceVars` with `placeholder "..."` will never work as expected. The placeholder will refer to the derivation created by `replaceVars`, not to the derivation that this is called from. This was the same with `substituteAll` previously.

Those were introduced in db10106dbc08ac5ffd4c314a7de08d71159844de, 45ab4bd68c8568a97b40a9356be0f460c536f9a6 and 1b125a40d6a28d377007586be725f10f53327216. @aucub @eclairevoyant

Found those with my [new tools](https://github.com/technowledgy/refactor-tractor) around the [`replaceVars` refactor](https://github.com/NixOS/nixpkgs/issues/237216) based on [ast-grep](https://ast-grep.github.io/). @philiptaron

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] ~~x86_64-darwin~~
  - [ ] ~~aarch64-darwin~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376728
base-commit: 12be7800f5487a781dcffc487ef010fa35b2a03c
