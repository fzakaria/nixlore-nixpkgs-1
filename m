From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd.sysusers.enable` breaks `hashedPasswordFile`
Date: Sat, 08 Jun 2024 20:52:27 +0000
Message-ID: <318365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318365
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After enabling `systemd.sysusers.enable` ([ref](https://github.com/TheRealGramdalf/nixos/blob/3205ce68975aad8247c8202c4c01e41d2b257c21/config/hosts/aerwiar/configuration.nix#L5-L11)) while enabling `hashedPasswordFile`, attempting to `nixos-rebuild boot --flake .#` fails with `cat: /persist/secrets/passwdfile.gramdalf: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `systemd.sysusers.enable`
2. Add a `normalUser` with a `hashedPasswordFile` ([ref](https://github.com/TheRealGramdalf/nixos/blob/3205ce68975aad8247c8202c4c01e41d2b257c21/flake.nix#L57-L62))
3. Attempt to `nixos-rebuild boot --flake .#`

### Expected behavior
The `hashedPasswordFile` is used, but not added to `/nix/store`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

The suggested `nix log` only gives a single error line, complaining that the file doesn't exist. Copy/pasting the `cat` command works, I assume this to be due to the nix build environment being sanitized, with limited access to the filesystem as a whole.
The source comes from this [part of the file](https://github.com/NixOS/nixpkgs/blob/e8057b67ebf307f01bdcc8fba94d94f75039d1f6/nixos/modules/system/boot/systemd/sysusers.nix#L44C1-L48C6), which attempts to read the `hashedPasswordFile` at build time rather than activation (which was the previous behavior)
Semi related to https://github.com/NixOS/nixpkgs/issues/307159

### Notify maintainers

@nikstur  @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix on  main [$!?]
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318365
