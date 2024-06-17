From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: systemd-tmpfiles fails silently if / is not owned by root:root
Date: Mon, 17 Jun 2024 23:35:57 +0000
Message-ID: <320638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320638
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I bought a Atomic Pi (Atom something board) and tried installing NixOS on it for Kodi and other stuff.

Even with `hardware.opengl.enable`, `/run/opengl-driver` didn't appear. At first I thougth that it would be the eMMC because the previous owner had issues with it but actually it wasn't the eMMC.

If I ran `systemd-tmpfiles --create` it gave me warnings about / being owned by a user that is not root:root. Something kinda expected as I did the installation from a SteamOS (Holoiso?) recovery image that was there and it auto mounted the partition that would be my / and chmod the mountpoint folder to that current user.

![image](https://github.com/NixOS/nixpkgs/assets/15693688/a103dd33-e7ea-4c64-90dd-069814c15894)

I fixed that by simply doing a `sudo chown root:root /` and it worked properly and Kodi stopped crashlooping.

I am able to solve that by running a `chown root:root /` at boot, activation script maybe? But I need to know a proper way to test this, like, run a command at vm creation time to set the owner of / then the activation step to chmod it back before systemd-tmpfiles kicks in then check if the tmpfiles were created with the fix and if not without the fix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Mount the rootfs and /boot to install NixOS but actually / is owned by the current user instead of root
2. Install NixOS there, any generation
3. Realise that systemd-tmpfiles is broken on first boot

### Expected behavior
Something chowning it to root before systemd-tmpfiles behave in a broken way.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320638
