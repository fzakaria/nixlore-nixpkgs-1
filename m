From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/guix: Guix service ACL file continuously being appended
Date: Sun, 10 Mar 2024 08:06:30 +0000
Message-ID: <294672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294672
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.guix.enable = true` into the NixOS system.
2. Boot into the NixOS system multiple times.
3. Check the file at `/etc/guix/acl` and see the duplicated entries.

### Expected behavior

The ACL file should only have one set of signing keys.

### Additional context

A solution could be implementing a way to declare substituters and its signing keys similar to Guix System and creating a derivation from those. See #293742.

### Notify maintainers

@foo-dogsquared

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.19, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/bjvqq8c79dbi59g7xzcc6lhl0f19m3d7-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294672
