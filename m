From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udp2raw packaged version runtime error
Date: Wed, 27 Nov 2024 23:09:16 +0000
Message-ID: <359699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359699
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When I run `sudo udp2raw -c -l 127.0.0.1:50001 -r 127.0.0.1:443` using the nixpkgs version I get:

`/build/source/network.cpp:1717:11: runtime error: null pointer passed as argument 2, which is declared to never be null`

when I use the local version like `sudo /home/iopq/Downloads/udp2raw  -c -l 127.0.0.1:50001 -r 127.0.0.1:443` the error is not present

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p udp2raw
2. sudo udp2raw -c -l 127.0.0.1:50001 -r 127.0.0.1:443

## Expected behavior
The program should not have that error, and it should work, it seems the functionality is completely broken for me with the packaged version and it doesn't connect to server

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, SnowflakeOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

## Notify maintainers

@chvp

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359699
