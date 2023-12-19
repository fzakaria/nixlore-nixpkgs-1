From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spaceFM error on start
Date: Tue, 19 Dec 2023 14:53:55 +0000
Message-ID: <275426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275426
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On NixOS 23.11 spaceFM core dumps when I start it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install spaceFM either with `nix-shell -p spaceFM` or by adding it to `users.users.<username>.packages` of your NixOS config.
2. Start spaceFM with `spacefm`
3. The following error is printed to the terminal:
```console
(spacefm:335024): SpaceFM-WARNING **: 15:46:59.896: No root settings found in /nix/store/8x34s3jbj2cnpcakdbfrma5c2bmr2r88-spacefm-1.0.6/etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.
Segmentation fault (core dumped)
```
### Expected behavior
`spacefm` should start without errors.

### Notify maintainers

@obadz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(yoda): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275426
