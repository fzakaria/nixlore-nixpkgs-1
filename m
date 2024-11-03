From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-install` attempts to execute activation script
Date: Sun, 03 Nov 2024 19:42:38 +0000
Message-ID: <353476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353476
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've got a configuration that adds some things to the activation script, namely bind mounts for an ephemeral root setup. Recently I completed a reinstallation of my system, and this was my main hiccup as it seemed to execute the activation script. This caused `/etc/machine-id` to attempt linkage within the newly installed system before `systemd` had activated, which made it a blank file. This then continued to fail the installation, explaining that `machine_file.readlines()[0]` from the systemd-boot python script failed as there were no lines to read.

This does not occur when performing a `nixos-rebuild boot` from an installed minimal system, since it doesn't attempt to fire the activation script. I feel like this qualifies as a bug, and if its not, I don't understand the design choice, since activation occurs at boot later anyways, why does it need to fire within the chroot environment?

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
I did not expect the activation script to fire, since I expected that to happen post-install when booting into the system for the first time.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/353476
