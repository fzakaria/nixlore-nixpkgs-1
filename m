From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation/incus: secureboot is not working
Date: Tue, 17 Dec 2024 17:36:37 +0000
Message-ID: <365950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365950
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I noticed that incus is probably using the wrong EDK2/OVMF. Although qemu includes edk2-x86_64-secure-code.fd which probably supports secureboot and seems most likely to be the right choice, incus is using OVMF_CODE.4MB.fd from an incus-ovmf folder in nix store, which is a symlink to files in OVMF-202408.01-fd/FV folder.

I previously troubleshooted a similar problem in opensuse, and it was an issue regarding incorrect links to EDK2/OVMF files, so I suspect there may be a simple way to have it use the correct files for secureboot to function properly when enabled.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set up incus
2. run: `incus launch images:debian/bookworm debvm -c security.secureboot=true --vm` to start a debian vm
3. run `mokutil --sb-state` and see that secureboot is not enabled.

## Expected behavior

modutil --sb-state should show secureboot as enabled, as it does on other distributions.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365950
