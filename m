From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Carla package segfault
Date: Thu, 18 Jul 2024 18:28:13 +0000
Message-ID: <328241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328241
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run the `carla` executable from the carla package, it segfaults.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#carla`

### Additional context
`strace`-ing the binary reveals that the segfault occurs when carla tries to create a directory inside the nix store
`mkdir("/nix/store/a7zdk1rdvc5a4sxpyhfpax794qy15kms-carla-2.5.8/share/carla/widgets/__pycache__", 0777) = -1 EROFS (Read-only file system)`

### Notify maintainers
@minijackson 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.11 (Vicuna), 24.11.20240716.ad0b5ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/70y8v9qfn34sdfsnwh3l9772lk4rpfiy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328241
