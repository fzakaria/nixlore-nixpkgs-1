From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv: system-wide config is in Nix store
Date: Mon, 22 Jul 2024 22:11:45 +0000
Message-ID: <329258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329258
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mpv cannot be configured systemwide with `/etc/mpv/mpv.conf`. The default build configuration (see **FILES** section in **mpv(1)** manpage) leads mpv to look into the Nix store for `/etc/mpv/mpv.conf` (e.g. `/nix/store/08a907bw4csdc44408a992lnc9v2802c-mpv-0.38.0/etc/mpv/mpv.conf`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make `/etc/mpv/mpv.conf` with some config values, like `speed=3`.
2. Nothing changes.

### Expected behavior
mpv should look in `/etc/mpv` for configuration, not in the Nix store.

### Notify maintainers
@AndersonTorres
@fpletz
@globin
@ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11pre655136.1d9c2c9b3e71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329258
