From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flip the default value of `ignoreCompilationError` to `false` for Emacs package
Date: Sat, 17 Aug 2024 19:27:06 +0000
Message-ID: <335442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335442
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/328573, `ignoreCompilationError` is added to elisp build helpers.  To keep the old behavior, its default value is `true`, which means `nix build` succeeds even if there are native compilation errors.

Flipping the default value of `ignoreCompilationError` to `false` means native compilation errors cause `nix build` to fail.  This is desirable  because native compilation errors usually mean packaging issues or issues in the package itself.

In my test, 12.7% of `emacsPackages` fail to build if `ignoreCompilationError` is set to `false`.  So to flip its default value, we need to fix native compilation for those packages first.

The first and easy part is done in https://github.com/NixOS/nixpkgs/pull/335440.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335442
