From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 14:59:23 +0000
Message-ID: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Stage 1 stops after LUKS unlock and the "starting LVM and device mapper" with an undescript error. Launching an interactive shell revealed that, while the LUKS devices are opened and available, trying to mount any of my two btrfs from the mapped devices directly does not work; always failing to find the other device (2x2 setup).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have one btrfs spanning two LUKS devices
2. Try to boot with 85f1ba3e51676fa8cc604a3d863d729026a6b8eb and boot.debug1devices
3. `mount /dev/mapper/devicenamehere /somewhere` in the debug shell

### Additional context
Add any other context about the problem here.

Does not happen with 63678e9f3d3afecfeafa0acead6239cdb447574c.

How the hell did this pass CI?

### Notify maintainers

@aszlig @lheckemann @nikstur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265668
