From: "jsparkes" <jsparkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbclPackages.qlot missing qlot shell script
Date: Fri, 09 Feb 2024 09:16:19 +0000
Message-ID: <287442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287442
X-GitHub-Login: jsparkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I build the qlot package myself, it installs a shell script in /usr/local/bin/qlot.  This script
is used in Makefiles to run qlot to install dependencies.   I don't see the script in my ~/.nix-profile/bin.

The contents of the script from my local install:
```
#!/bin/sh
export QLOT_SETUP_FILE=/home/nixos/quicklisp/local-projects/qlot/.qlot/setup.lisp
exec /home/nixos/quicklisp/local-projects/qlot/scripts/run.sh "$@"
```
This obviously needs to be updated for Nix, but is beyond my current capabilities.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install sbclPackages.qlot
2. ls ~/.nix-profile/bin/qlot fails

### Expected behavior
A working shell script named "qlot" is created.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[nixos lem]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.4117.6832d0d99649`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287442
