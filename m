From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Always use `lazyAttrsOf`? Rename `attrsOf` to `strictAttrsOf`?
Date: Tue, 12 Mar 2024 20:51:30 +0000
Message-ID: <295419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`attrsOf` has a fatal flaw, which is that it needs to perform a `filterAttrs` behind the scenes for `mkIf`, making it unexpectedly strict, with infinite recursions, unrelated errors and worse performance as a consequence in a significant number of cases.

I believe the rule "mkIf for submodules, optionalAttrs for attrsets" works at least as well as the status quo, but I haven't proven it, and everyone will need to be made aware of it, if Nixpkgs does switch.

### Steps To Reproduce

Such definitions as the following (although adding `.source` on both sides makes it work, but that's not always a possibility).
```nix
environment.etc."foo" = config.environment.etc."bar"
```
- https://github.com/srid/haskell-flake/issues/270
- https://github.com/NixOS/nixpkgs/issues/181427
- many more that aren't easy to find

### Expected behavior

No more infinite recursions.

### Additional context

### Notify maintainers

@roberth @infinisil

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295419
