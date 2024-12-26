From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-initrd-ng shouldn't strip kernel modules
Date: Thu, 26 Dec 2024 04:50:18 +0000
Message-ID: <368249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368249
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

make-initrd-ng strips all ELF files, which includes uncompressed kernel modules. This breaks them so the kernel can't load them, preventing boot if a module is needed to e.g. mount the root disk.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Disable module compression using e.g. custom config
2. Enable make-initrd-ng, e.g. `boot.initrd.systemd.enable = true;`
3. Observe that system can't boot if a kernel module is needed

## Expected behavior

Kernel modules are skipped and system can boot

## Screenshots

## Additional context

It is likely sufficient to skip the strip of paths ending in `.ko`. [Allegedly](https://unix.stackexchange.com/a/25433) kernel modules can be safely stripped using `--strip-debug` instead of `--strip-all`.

This bug won't happen on stock NixOS as it always compresses modules.

## Notify maintainers

@dasJ @ElvishJerricco @K900

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368249
