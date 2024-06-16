From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failure to remotely upgrade, using a process that has worked for years
Date: Sun, 16 Jun 2024 16:53:25 +0000
Message-ID: <320316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320316
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I don't know what's going on, but my remote-driven process for upgrading my laptop is failing. In a pretty weird way:
```
Installing Lanzaboote to "/efi"...
Collecting garbage...
Successfully installed Lanzaboote.
```
And then my laptop (device under upgrade) loses internet, and the install just... stops. My bootloader entries are not updated.

This feels... really, really, really, really bad. My only course is to reboot back into the old generation.

Like, did something happen to where systemd is getting rebooted before boot menu entries are updated? Because when I lose networking, its the exact, exact same conditions as https://github.com/NixOS/nixpkgs/issues/195777.

### Steps To Reproduce
Steps to reproduce the behavior:
1. I don't know exactly, other machines upgraded fine.

### Expected behavior

My bootloader entries are updated *before* restarting systemd stuffs.

This is on latest unstable: e9ee548d90ff586a6471b4ae80ae9cfcbceb3420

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
GitHub: https://github.com/NixOS/nixpkgs/issues/320316
