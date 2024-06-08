From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hashable-1.4.5.0 will break build purity of Haskell packages
Date: Sat, 08 Jun 2024 17:13:34 +0000
Message-ID: <318321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318321
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`hashable-1.4.5.0`](https://hackage.haskell.org/package/hashable) has been released on Hackage and may be propagated into a Stackage LTS and the Haskell package set here some time later. It includes a package flag `arch-native` that defaults to `True`, which means it enables `-march=native` in order to harvest SIMD speedup when compiling the vendored `xxhash` cbits.

This will cause the binaries built by Hydra depend on the specific CPU models of the builders. AFAIK in nixpkgs, the C/C++ compiler wrapper scripts do not contain logic to filter out `-march=native`, and packages that involve `-march=native` should be explicitly marked with `impureUseNativeOptimizations`. Given `hashable` is a very common Haskell dependency, before the real damage is caused downstream, I'd like to raise awareness of the potential issue here so the nixpkgs Haskell maintainers can apply the appropriate overrides when `hashable` is bumped in the package set.

Upstream issue (closed at the time of writing this one): https://github.com/haskell-unordered-containers/hashable/issues/308

### Notify maintainers

@domenkozar @maralorn @sternenseemann

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318321
