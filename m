From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot does not install/update if efiSysMountPoint != bootMountPoint and a XBOOTLDR partition exists
Date: Sat, 09 Nov 2024 02:53:27 +0000
Message-ID: <354668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354668
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

0. I have `efiSysMountPoint = /efi`
1. I have an xbooldr partition, but don't have systemd-boot configured to try to use it.
2. I had it mounted via `fileSystems`, though my understanding is that the generator would end up mounting it anyway.
3. A cursory review of bootctl code indicates that it auto-sniffs out my xbootldr partition mounted at /boot, and presumptively uses it, (and/or particularly when efiSysMountPoint is set to something else.

This results in it trying to install some loader files to `/boot`, when that is not the intent I've expressed (to some arguable extent) in my nixos configuration.

I think there's a guard in `systemd-boot-builder.py` that doesn't set the boot location flag under a condition. Relaxing that conditional so it's more/always explicitly set, could be a simple fix, I think. This is assuming bootctl will handle the efi and boot flags both being set to (again, in my case `/efi`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
5. ...
6. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354668
