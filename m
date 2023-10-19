From: "teomat" <teomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild with --target-host fails on a new install when also using -p <name>
Date: Thu, 19 Oct 2023 18:52:16 +0000
Message-ID: <262128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262128
X-GitHub-Login: teomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was experimenting with running nixos-rebuild to build on a newly installed remote machine.
Naming the boot entry with -p caused the error `error: opening directory '/nix/var/nix/profiles/system-profiles': No such file or directory`.

I was able to work around this issue by running a `nixos-rebuild -p ...` directly on the remote machine once, which created whatever was missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup a new nixos installation with no previous named boot entries
2. `nixos-rebuild switch --target-host <host> --build-host <host> -p test --flake .`

### Expected behavior
I expected nixos-rebuild to create all necessary files on the remote machine.

### Notify maintainers

@Profpatsch

### Metadata

Local system:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, NixOS, 23.05 (Stoat), 23.05.4392.b5f8ec6be261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Remote system:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.20231017.b5f8ec6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262128
