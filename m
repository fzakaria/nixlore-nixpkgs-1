From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodiPackages.sendtokodi: requires insecure youtube-dl, breaks stable
Date: Fri, 12 Jul 2024 13:06:00 +0000
Message-ID: <326548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326548
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to update nixos-24.05 from revision 194846768975b7ad2c4988bdb82572c00222c0d7 to 249fbde2a178a2ea2638b65b9ecebd531b338cf9, the check and build fail because `youtube-dl` is newly marked insecure (unstable PR: https://github.com/NixOS/nixpkgs/pull/325371, backport PR: https://github.com/NixOS/nixpkgs/pull/325506). This breaks users of the `kodiPackages.sendtokodi` package.

I don't need the youtube-dl functionality and I don't wanna allow this insecure package on my system. Therefore, I'd appreciate an easier method to not depend on youtube-dl. This requires being able to build sendtokodi without youtube-dl altogether (and ensure sendtokodi does not use it). Either by default or as build option. Upstream seems to be mostly inactive, they won't help us here.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Disallow insecure packages (default behavior)
2. Try to include sendtokodi on recent NixOS 24.05 (249fbde2a178a2ea2638b65b9ecebd531b338cf9 or later) or unstable
3. Bingo.

### Expected behavior
Stable NixOS doesn't break on channel updates.
Sendtokodi can be used without allowing any insecure packages.

### Notify maintainers

@pks-t @NixOS/kodi

### Metadata
(the relevant nixpkgs commits/PRs are already referenced, I cannot build the config on the broken revision)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326548
