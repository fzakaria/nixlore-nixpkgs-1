From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce bundled dependencies of librime
Date: Mon, 19 Feb 2024 01:32:12 +0000
Message-ID: <289883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289883
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

librime uses three bundled dependencies, which is not satisfying.

The good news is that two of them are in Nixpkgs and easy to be unbundled.  Only [darts-clone][1] needs to be packaged first.

[Here][2] is my attempt to unbundle these two dependencies.  I do not have expertise in C/C++ packaging, so take that with a grain of salt.

[1]: https://github.com/s-yata/darts-clone
[2]: https://github.com/NixOS/nixpkgs/commit/a250fe47790fad05c5d71cc2e99081df794525b9

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `rm --recursive --verbose include` to `postPatch` of librime
2. build librime
3. build fails

### Notify maintainers

@Vonfry

@NickCao @klchen0112 @xrelkd

@linsui

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289883
