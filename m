From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos's clangd don't respect -nostdinc
Date: Mon, 09 Dec 2024 07:06:04 +0000
Message-ID: <363479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363479
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`.clangd`:
```yaml
---
CompileFlags:
  Add:
    - -undef
    - -D__TI_COMPILER_VERSION__=7.4.24
    - -nostdinc
    - -nostdinc++
    - -isysroot/home/wzy/.local/share/c6000_7.4.24
    - -iwithsysroot/include
```
It still search `file:///nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include/stdio.h`,
not `/home/wzy/.local/share/c6000_7.4.24/stdio.h`.

For other OS (ArchLinux), it will work normally.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Download a C runtime and put them to a path, such as /home/wzy/.local/share/c6000_7.4.24
2. edit `.clangd`
3. use editor to edit a C file, `#include <stdio.h>`
4. search its path and find it is incorrect.

## Expected behavior

Arch Linux,
![Screenshot_20241209_150253](https://github.com/user-attachments/assets/5b2b200f-d6bd-461f-8749-9d32d7fbce5b)

## Screenshots

![Screenshot_20241209_150222](https://github.com/user-attachments/assets/f312136a-f1f5-4a13-9757-652502c1142d)

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

maintainer: @patryk27
last modifier: @JohnRTitor @ShamrockLee

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363479
