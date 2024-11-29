From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: baudline can't download src
Date: Fri, 29 Nov 2024 19:10:10 +0000
Message-ID: <360199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360199
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build baudline
2. 404 on source download page

## Build log

Build Log
```
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#baudline
baudline_1.08_linux_x86_64.tar.gz> trying https://www.baudline.com/baudline_1.08_linux_x86_64.tar.gz
baudline_1.08_linux_x86_64.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
baudline_1.08_linux_x86_64.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
baudline_1.08_linux_x86_64.tar.gz>   0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
baudline_1.08_linux_x86_64.tar.gz> curl: (22) The requested URL returned error: 404
baudline_1.08_linux_x86_64.tar.gz> error: cannot download baudline_1.08_linux_x86_64.tar.gz from any mirror
error: builder for '/nix/store/0x7ffvmnkwj6j2m6w76bs0ldlafmwn57-baudline_1.08_linux_x86_64.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.baudline.com/baudline_1.08_linux_x86_64.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download baudline_1.08_linux_x86_64.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/0x7ffvmnkwj6j2m6w76bs0ldlafmwn57-baudline_1.08_linux_x86_64.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/dcqm350hidfj789izjqlw8pm7ffr7kh8-baudline-1.08.drv' failed to build
```
## Additional context

## Metadata

> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241128.251e822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/6adv0yxjghqny1ip70j1piib30fkqldg-source`

## Notify maintainers
@bjornfor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360199
