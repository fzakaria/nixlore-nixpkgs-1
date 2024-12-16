From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 12:42:31 +0000
Message-ID: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Have lib missing :
[open-vm-tools](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/op/open-vm-tools/package.nix)

## Steps To Reproduce

Im try to connect to open-vm-tools that fail because `libpam.so.0` is needed
You can see this message :
```
[2024-12-09T14:12:24.671Z] [ warning] [VCGA] [615] System PAM libraries are unusable: libpam.so.0: cannot open shared object file: No such file or directory
```
## How to fix ?

We probably need to add : (but have try that and i think need more than just add this)

`"--with-pam=pam"` in `configureFlags`
Also you can see : https://gitweb.gentoo.org/repo/gentoo.git/tree/app-emulation/open-vm-tools/open-vm-tools-12.5.0.ebuild

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@joamaki @kjeremy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365587
