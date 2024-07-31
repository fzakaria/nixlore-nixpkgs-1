From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inetutils ping concurrent usage gives DUP! errors
Date: Wed, 31 Jul 2024 01:24:44 +0000
Message-ID: <331182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331182
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you run two ping commands at the same time, e.g. run this multiple times:
```sh
nix-shell -p inetutils --command "ping 192.168.1.1"
```
You'll see that it will "mix" the requests (observe `icmp_seq`), e.g.:

![image](https://github.com/user-attachments/assets/b16e647f-dcc7-435c-bc28-c873c343429a)

### Steps To Reproduce
Steps to reproduce the behavior:
1. use inetdutils' ping
2. that's it

### Expected behavior
no dups

### Screenshots
already above

### Additional context

this only seems to happen on macOS. NixOS seems to be fine using the same package.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331182
