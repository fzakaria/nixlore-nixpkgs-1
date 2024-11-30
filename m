From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `glibc_multi` has binaries with wrong architecture when cross compiling
Date: Sat, 30 Nov 2024 20:47:41 +0000
Message-ID: <360552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360552
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

Build
```nix
(import nixpkgs {
  localSystem.system = "aarch64-linux";
  crossSystem.system = "x86_64-linux";
}).glibc_multi
```
and then run `file result/lib/32/libc.so.6`. Observe that this is an ARM aarch64 ELF file.

## Expected behavior

Should be 32-bit Intel 80386.

## Additional context

Reverting this PR seems to fix the issue: https://github.com/nixOS/nixpkgs/pull/220192

## Notify maintainers

@Ma27 @ConnorBaker

Also tagging @Cynerd and @alyssais as you were involved in the above PR, and may have an idea about this.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360552
