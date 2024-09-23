From: "ntkme" <ntkme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stub-ld does not throw `ENOENT` like missing ld.so
Date: Mon, 23 Sep 2024 22:34:17 +0000
Message-ID: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080
X-GitHub-Login: ntkme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While it's good that stub-ld does give user some human friendly information, the behavior has diverged from the actual behavior of missing ld.so, that stub-ld does not "throw" an ENOENT error in `execve` syscall.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Calling `exec()`  on a foreign executable in ruby programming language.

### Expected behavior
`exec()` foreign executables in ruby should throw `Errno::ENOENT` with stub-ld, after printing the human friendly message to stderr.

It might be tricky that stub-ld need to be implemented in a way that's more close to the how a real ld.so works, but should be feasible.

### Additional context

The `sass-embedded` ruby gem relies on `ENOENT` to be thrown in order to detect NixOS and launch the correct elf interpreter. However, this no longer works since the introduction of `stub-ld`. See https://ntk.me/2023/06/04/invoking-ld-linux-so/

### Notify maintainers

@tejing1

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344080
