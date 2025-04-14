From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.haskell.documentationTarball: switch to random
Date: Mon, 14 Apr 2025 19:14:34 +0000
Message-ID: <398647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398647
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only need *a* package, to test the "documentationTarball" function, not specifically vector. I guess we should use a package that is rarely broken itself... for which a *dependency* of vector should be a good choice. I took a random one... "random"!

The error for vector-docs before was something like this:
```
benchlib/Bench/Vector/TestData/ParenTree.hs:3:1: error: [GHC-22211]
    Could not load module ‘Data.Vector.Unboxed’.
    There are files missing in the ‘vector-0.13.2.0’ package,
    try running 'ghc-pkg check'.
    Use -v to see a list of the files searched for.
  |
3 | import qualified Data.Vector.Unboxed as V
```
This indicates a packaging problem for `vector`, so nothing we should worry about here.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398647
base-commit: e4cf55554a5f895b63e21dd3b69e0c53e8c74391
