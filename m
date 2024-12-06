From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Fri, 06 Dec 2024 03:00:04 +0000
Message-ID: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
After upgrading to 24.11 my VM in VMWare Workstation X11 wouldn't work (black screen). Further investigation uncovered segmentation fault in X11 when it was trying to load GLX (the log here https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2521882766). Turning off 3D acceleration in VMWare Workstation fixed the issue.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install VMWare Workstation and create NixOS VM
2. Set video driver to vmware
3. Turn on 3D acceleration

## Expected behavior

X11 starts

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/etc/channels/nixpkgs`

## Notify maintainers
@NickCao @kjeremy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362294
