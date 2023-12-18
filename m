From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `watch` command failed to display special characters such as unicode (`procps` not build with `--enable-watch8bit`)
Date: Mon, 18 Dec 2023 16:19:26 +0000
Message-ID: <275220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275220
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`watch` command cannot display special characters, like the lines in `tree` command.
It may be caused by the missing `--enable-watch8bit` build flag.
https://discourse.nixos.org/t/watch-command-failed-to-display-special-characters/36687

Andrew said this in the forum:

That looks right to me. You can test it with:
```bash
nix-shell \
  --packages 'procps.overrideAttrs (a: {
    configureFlags = a.configureFlags ++ [ "--enable-watch8bit" ];
  })' \
  --run 'watch echo ✓'
```
Debian, Arch, and Red Hat already do in their packaging.

Thanks so much!

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...run `watch tree`.
2. ...lines of the `tree` command are missing.
3. ...

### Expected behavior
All characters should be displayed correctly.

### Notify maintainers

@typetetris

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275220
