From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsm: fumon.service user unit fails to start
Date: Thu, 12 Dec 2024 11:43:40 +0000
Message-ID: <364559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364559
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

UWSM automatically enables a user service named `fumon.service` which fails to start due to not finding the `fumon` executable.

## Steps To Reproduce

Steps to reproduce the behavior:

1. run `systemctl --user start fumon` in a terminal
2. see error message

## Expected behavior

No error message

## Additional context

Creating a systemd unit through home-manager with the line:
```nix
ExecStart = lib.getExe' pkgs.uwsm "fumon";
```
solves the problem for me.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 25.05 (Warbler), 25.05.20241209.a73246e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - channels(nico): `"home-manager"`
 - nixpkgs: `/nix/store/yw6kg4rb9v8s3ypjbpspig5r81m4lr5s-source`

## Notify maintainers

@JohnRTitor @kai-tub

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364559
