From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: micro-headless (or similar)
Date: Mon, 02 Sep 2024 04:05:10 +0000
Message-ID: <338934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338934
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `micro` package depends on wayland/x11, making its use in servers unnecessarily cumbersome.

This is nothing a simple overlay can't help with,

```nix
nixpkgs.overlays = [ (final: prev: {
 micro-clionly = prev.micro.override {
  withXclip = false;
  withWlClipboard = false;
 };
}) ];
```

but that requires building the package from source and is yet another thing to learn for newbies (plus, some may not notice the dependencies and inadvertently end up putting wayland on their servers... ask me how I know :wink:).

Would a separate `micro-headless` (or similar name) package be worth it? 
(possibly, together with some `programs.micro` options?)

`micro` mantainers: @AndersonTorres @pbsds

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338934
