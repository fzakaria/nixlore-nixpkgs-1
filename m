From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudcompare: cannot mix incompatible Qt library
Date: Sat, 13 Jul 2024 12:02:23 +0000
Message-ID: <326802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326802
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cloudcompare package fails on start with following error message
```
QSocketNotifier: Can only be used with threads started with QThread
Cannot mix incompatible Qt library (5.15.12) with this library (5.15.14)
[1]    984314 IOT instruction (core dumped)  ./result/bin/CloudCompare
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-build -A cloudcompare`
2.
```
./result/bin/CloudCompare
QSocketNotifier: Can only be used with threads started with QThread
Cannot mix incompatible Qt library (5.15.12) with this library (5.15.14)
[1]    984314 IOT instruction (core dumped)  ./result/bin/CloudCompare
```
### Expected behavior
Application should be able to start.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@nh2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.96, NixOS, 23.11 (Tapir), 23.11.20240702.7144d62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(imincik): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/store/6viki0xn0rpxw1spfn1kp1ii2s19v75x-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326802
