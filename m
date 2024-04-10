From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish standard functions do not end up in the nixos system store path
Date: Wed, 10 Apr 2024 20:59:42 +0000
Message-ID: <303208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303208
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the `share/fish/functions` directory does not end up in `/var/run/current-system/sw`.

i belive this may be the cause of a transient failure where __fish_seen_subcommand_from was unable to be found (although it seems that has been fixed for the time being after i loaded the file manually)

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `programs.fish.enable = true` in your nixos config
2. `ls /var/run/current-system/sw/share/fish`
3. ...

### Expected behavior
the files should be there, and the functions defined there should resolve.

### Notify maintainers
@adamcstephens @cole-h @winterqt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.10, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(binarycat): `"stable-23.05, unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303208
