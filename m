From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All keyboard input blocked by `interception-tools` after a rebuild
Date: Thu, 26 Oct 2023 06:14:05 +0000
Message-ID: <263513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263513
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't reproduce this consistently, but basically every time there's an update to `interception-tools` (more specifically, when the derivation hash changes), all of my keyboard input will freeze after a `nixos-rebuild`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Wait until there's a `interception-tools` update
2. `nixos-rebuild`

### Expected behavior
My keyboard input doesn't freeze

### Additional context
I checked `journalctl -u interception-tools.service`, but there wasn't any errors.

### Notify maintainers
@vyp

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11.20231024.8efd5d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/z1nvpjx9vd4151vx2krxzmx2p1a36pf9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263513
