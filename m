From: "benoitdr" <benoitdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Layout rendering problem in jupyterlab-git
Date: Thu, 29 Feb 2024 09:54:19 +0000
Message-ID: <292301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292301
X-GitHub-Login: benoitdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The diffs appear inline (head version on top of working version) instead of side-by-side.
Scrolling down is also not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create shell.nix file
```
with import <nixpkgs> {};
pkgs.mkShell {
  packages = with pkgs; [
    (python310.withPackages (ps: with ps; [
      jupyterlab
      jupyterlab-git
    ]))
  ];
}
```
2. nix-shell
3. jupyter lab

### Expected behavior
The diffs should appear side-by-side, head version on the left column and working version on the right column

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/42088585/91946f41-1b85-4719-acb0-7824e76a8ff3)

### Notify maintainers
@chiroptical
@natsukium
@mweinelt
@symphorien
@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4166.20f65b86b648`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292301
