From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add __toString tag to top-level attrset
Date: Thu, 11 Jul 2024 09:23:11 +0000
Message-ID: <326266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add a hint for reducing the representation of the nixpkgs to a simple string. This is for the benefit of evaluators that will eagerly convert lazy attrsets to string literals when they encounter a `__toString` function. This is similar to how attrsets with `outPath` are handled during normal evaluation.

---

I do have an evaluator frontend for querying Nix expressions and returning non-lazy results, and checking for `__toString` and `outPath` is the most reasonable heuristic that I can think of for halting recursion into attrsets.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326266
base-commit: f917955188bd3e4ef1b09566bb8f91fde0a1c2e1
