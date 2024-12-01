From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Out-of-tree kmods should always make `Module.symvers` available in `$dev`.
Date: Sun, 01 Dec 2024 02:48:19 +0000
Message-ID: <360648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360648
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Out-of-tree kernel modules today do not have a common buildHook or builder, which leaves it up to individual developers to ensure that `Module.symvers` is placed into `$dev` for other out-of-tree modules to consume. Very few are doing this today, which means that adding a new kmod that depends on another kmod will usually require changes (and rebuilds) for the existing kmod. 

But virtually every out-of-tree kernel module is using kbuild under the hood and kbuild will always produce this file, so it's entirely possible to implement a hook that solves this once-and-for-all.   

## Additional context

Opened this after encountering this when packaging a new kmod [here](https://github.com/NixOS/nixpkgs/pull/360375)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360648
