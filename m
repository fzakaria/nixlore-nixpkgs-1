From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] haskellPackages: stackage LTS 23.8 -> LTS 23.17
Date: Sun, 06 Apr 2025 16:02:38 +0000
Message-ID: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly sure what the plan would be for a stackage bump that goes on as long as this one - would we bump stackage inbetween as well? Or would we wait with that for the next cycle? If so, the first couple of commits could still be applied right now.

Given that we might not end up having another cycle than the current one before release of 25.05, I think we should bump stackage once more.

I first went through some custom overrides / extra packages and removed them, where stackage had already caught up in the past. Then updated stackage LTS to 23.17 and fixed the minimum that I found, so that at least `cabal2nix` can be built and the hackage update script keeps working.

Commit-wise, I needed to be a bit clever, so I added the `extra-packages` for `commonmark-pandoc` a few commits before I made use of it to fix pandoc. Otherwise, I would have been at a dead end, not being able to regenerate the package set at that time anymore.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396589
base-commit: 403f8b89965c5bae60092a85582d55fcaa3e4473
