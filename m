From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-users-groups.pl dry-activate failure
Date: Wed, 22 Nov 2023 16:15:55 +0000
Message-ID: <269232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269232
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`update-users-groups.pl` relies on the `NIXOS_ACTION` envvar to determine when it is dry-activated, but if you don't use `nixos-rebuild` this might not be set.
```console
❯ nixos-rebuild --flake . build
❯ ./result/dry-activate
...
write_file '/var/lib/nixos/.tempt_rMq' - sysopen: Permission denied at /nix/store/38hbyd1gwyszqslh3wycv5ly03dr75gj-update-users-groups.pl line 23.
Activation script snippet 'users' failed (13)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild build` a recent version of nixos
2. run `result/dry-activate` directly
3. observe error from `update-users-groups.pl` (or observe that it did actually change your system)

### Expected behavior
Correctly use the dry-activate code path and not modify the system

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dasJ @grahamc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.05 (Stoat), 23.05.20231119.0c5678d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269232
