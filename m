From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: contour
Date: Tue, 01 Oct 2024 18:31:23 +0000
Message-ID: <345752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345752
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build contour on a revision >= 648fd81e3e4834328d5d79f6fa22981f4d75ac89

### Additional context

I've bisected between today and the first of september this year, and found the
commit that introduced this issue:
```
648fd81e3e4834328d5d79f6fa22981f4d75ac89 is the first bad commit
commit 648fd81e3e4834328d5d79f6fa22981f4d75ac89
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Fri Sep 27 03:20:31 2024 +0000

    boxed-cpp: 1.4.2 -> 1.4.3

 pkgs/by-name/bo/boxed-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
bisect found first bad commit
```
Seems like the package maintainer also maintains `boxed-cpp`.

### Notify maintainers

@moni-dz

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345752
