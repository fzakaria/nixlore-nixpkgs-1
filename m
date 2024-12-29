From: "Gashmob" <Gashmob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rpmbuild` executable from `rpm` package has insuficient permissions
Date: Sun, 29 Dec 2024 16:02:04 +0000
Message-ID: <369167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369167
X-GitHub-Login: Gashmob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In a C++ project with dependencies managed with nix, I use CPack to generate a rpm package. I recently updated the pin and it seems that `rpmbuild` can no longer generate the package due to denied permission:
```
error: cannot open Packages database in /nix/store/3vnbv7x3prznh4k61lq2vdnsyfyrncq4-rpm-4.20.0/var/lib/rpm
error: Unable to open temp file: Permission denied
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Clone the repository https://github.com/Fil-Language/filc and checkout on branch `54-update-dependencies`
2. run `nix-shell --run 'build_rpm_package'`

## Expected behavior

On branch master (old pin) it works when running `nix-shell --run 'bin/build_rpm_package.sh'`

## Screenshots

## Additional context

I fixed the problem by using the pin I used before, details in this commit https://github.com/Fil-Language/filc/commit/cb51bf03a0d9ce56d548e4969f1c314b572c0e04

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Linux Mint, 22 (Wilma), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Notify maintainers

@copumpkin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Edit: add details in additional context

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369167
