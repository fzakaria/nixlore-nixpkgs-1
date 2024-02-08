From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.systemd.enable = true; breaks lxd container
Date: Thu, 08 Feb 2024 00:40:39 +0000
Message-ID: <287097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287097
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
with the option set the container wont start properly

### Steps To Reproduce
Steps to reproduce the behavior:
1. incus launch images:nixos/unstable test-nixos -c security.nesting=true
2. incus exec test-nixos bash (opens shell in container, below commands should be typed in the spawned shell)
3. add boot.initrd.systemd.enable = true;  to /etc/nixos/configuration.nix
4. nixos-rebuild switch
5. reboot

### Expected behavior
container boots properly
### Screenshots

### Additional context
/run/current-system missing, seems like activation didn't run properly

running /nix/var/nix/profiles/system/activate manually fixes the issue

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.15, NixOS, 24.05 (Uakari), 24.05pre580425.faf912b08657`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-24.05pre580425.faf912b08657"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287097
