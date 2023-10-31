From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid channels added to root channels list
Date: Tue, 31 Oct 2023 15:12:42 +0000
Message-ID: <264602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264602
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Invalid channels added to root user
```
$ sudo nix-channel --list
" "
nixos "https://nixos.org/channels/nixos-unstable
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Rebuild against nixos-unstable

### Expected behavior
Don't add garbage channels

### Screenshots

### Additional context

Already tried manual cleanup
```sh
nix-channel --remove '"'
nix-channel --remove 'nixos'
nix-channel --add https://nixos.org/channels/nixos-unstable
```
(all as root)

However, these broken channels returned after rebuilding.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/z6w242l49pbrdawkz5vdhfxh2mvsj36c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264602
