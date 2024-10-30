From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `types.coercedTo` does not support type merging
Date: Wed, 30 Oct 2024 02:06:21 +0000
Message-ID: <352253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352253
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Type merging is not implemented for `coercedTo`.

### Steps To Reproduce

Have two declarations of type `coercedTo a f b`.

### Expected behavior

1. `(coercedTo a f b).typeMerge (coercedTo a2 null b2)` = `coercedTo (a.typeMerge a2) f (b.typeMerge b2)`
2.  `(coercedTo a f b).typeMerge b2` = `coercedTo a f (b.typeMerge b2)`
  - but since type merging must be symmetric, also `b2.typeMerge (coercedTo a f b)`... However, `coercedTo` does not control `b2.typeMerge`. Can we make all `b2.typeMerge` try to fall back to `b.typeMerge`? Prevent infinite (mutual) recursion.

(1) without (2) is already a significant improvement.

### Screenshots

### Additional context

- WIP solution: https://github.com/NixOS/nixpkgs/pull/352252

### Notify maintainers

@infinisil @roberth

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352253
