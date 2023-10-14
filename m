From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia.forceFullCompositionPipeline disables second monitor
Date: Sat, 14 Oct 2023 20:54:43 +0000
Message-ID: <261112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261112
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
By enabling `hardware.nvidia.forceFullCompositionPipeline`, it fixes the screen tearing as expected, but disables a 2nd monitor.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the default nvidia settings from the wiki
2. Change `open` to `false` and `forceFullCompositionPipeline` to `true`
3. Rebuild and reboot
4. Observe that only one screen is turned on and detected by nvidia

### Expected behavior
Second monitor works as before.

### Screenshots

### Additional context
Both monitors work when `hardware.nvidia.forceFullCompositionPipeline = false`.

### Notify maintainers
@schuelermine

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20231006.87828a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261112
