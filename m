From: "TheRedScreen64" <TheRedScreen64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Sun, 15 Sep 2024 08:10:43 +0000
Message-ID: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999
X-GitHub-Login: TheRedScreen64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the [wiki](https://nixos.wiki/wiki/Restic) a security wrapper is used to create a binary that doesn’t run as root user but has full file access. But when creating a restic service through services.restic.backups it doesn’t use this wrapper. Instead it will run as root user unless a user is specified. It doesn’t seem like there is an option to make it run the wrapper binary.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a security wrapper according to the wiki
2. Create a restic backup service

### Expected behavior
There should be an option, or even by default, to make the service run the wrapper binary with the wrapper user so that it has full file access without running as root.

### Additional context
I want to backup a dir that includes files owned by different users, some even by the root user. From my understanding the security wrapper should allow me to backup this dir without running the service as root.

### Notify maintainers
@kai-tub

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341999
