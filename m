From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udev rules substitution: grep: warning stray \ before /
Date: Sun, 02 Jun 2024 01:55:58 +0000
Message-ID: <316561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316561
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Really just a minor annoyance, every time I build my config I get the below line:
```
Checking that all programs called by absolute paths in udev rules exist... grep: warning: stray \ before /
```
Really just appears to be here:
https://github.com/NixOS/nixpkgs/blob/88efecc7e88048b5e50047735f4481b1c2166973/nixos/modules/services/hardware/udev.nix#L96

Not entirely sure what the correct fix is there, the `"\/` doesn't make much sense to me.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a config where udev rules have changed

### Expected behavior
No spurious grep warnings.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05.20240522.1a7abfa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/yl4zyaiyd3zq0l2hfp2m77s6hn84vnjs-source`
```
(uh, I think the weird versions there is because of nixos-infect things, really need to fix that. but it's been happening for at least 23.11 onwards, maybe earlier)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316561
