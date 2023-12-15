From: "Chemrat" <Chemrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plymouth breaks terminal/X11 with nvidia on NixOS 23.11
Date: Fri, 15 Dec 2023 15:45:15 +0000
Message-ID: <274491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274491
X-GitHub-Login: Chemrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating to NixOS 23.11, on boot when plymouth is supposed to show up, screen just stops updating - it is stuck displaying the first few boot lines (I can still ssh or log in just by blindly typing, then type reboot and reboot). X11 never loads either, hanging on loading nvidia module judging by the log.

After typing `reboot`, terminal actually briefly updates with shutdown log.

1. Disabling xserver doesn't seem to affect this. Not sure if any traces of nvidia would be left in the system at that point.
2. Rolling back kernel or nvidia drivers to 23.05 versions doesn't seem to affect this.
3. modeset or fbdev options of nvidia module don't seem to affect this.
4. Disabling `boot.plymouth.enable = true;` fixes both terminal and X11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `boot.plymouth.enable = true;`, I also have `boot.loader.grub.gfxmodeEfi = "1920x1080x32";` if that matters
5. Try to boot on my hardware (AMD CPU, Nvidia RTX 4090 GPU)

### Expected behavior
System boots into terminal or X11 as normal as on 23.05

### Additional context
I assume it's either upstream plymouth or nvidia bug but I haven't found or reported it yet.
Mostly reporting this because it resulted in a broken system for me. I can try to narrow down `configuration.nix` where the issue is reproducible if it's worht investigating.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.1779.cf28ee258fd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274491
