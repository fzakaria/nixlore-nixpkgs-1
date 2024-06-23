From: "ClockGen" <ClockGen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma6 plasmashell: task manager icons break with nixos rebuild
Date: Sun, 23 Jun 2024 19:28:00 +0000
Message-ID: <322023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322023
X-GitHub-Login: ClockGen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Icons added to the task manager in plasmashell break after rebuilding nixos and running `nix-collect-garbage -d`.

![Screenshot_20240623_220439](https://github.com/NixOS/nixpkgs/assets/12116711/4e0b9de4-7d31-4837-919d-6e4228d0e4f1)

After examining `~/.config/plasma-org.kde.plasma.desktop-appletsrc`, I noticed that added entries reference absolute path
in /nix/store instead of `/run/current-system/sw/share/applications`.

![Screenshot_20240623_220826](https://github.com/NixOS/nixpkgs/assets/12116711/038ebfc8-4c38-4ca8-8ffe-a6ec7d6cfb03)

So plasmashell can no longer find desktop entries in old system path, because it was garbage collected.

This seems to happen because desktop entries in application launcher itself are now referencing absolute path (however application launcher works fine).

![Screenshot_20240623_220523](https://github.com/NixOS/nixpkgs/assets/12116711/6d3d2ea2-4133-459c-961c-e20ba3dc4896)

Note that old behavior in plasma5 (I have a machine that still runs tapir and I didn't rebuild or update since 2023) is to reference `/run/current-system/sw/share/applications` instead and this path is present in `~/.config/plasma-org.kde.plasma.desktop-appletsrc` after adding icons to the task manager or browsing desktop entry paths in application launcher itself.

For now, I simply edited my applet config and replaced absolute paths with `/run/current-system/sw/share/applications` and it works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add some icons to the task manager
2. Rebuild nixos and run nixos-collect-garbage -d
3. Observe broken icons on next plasmashell restart

### Notify maintainers

@K900 
@SuperSandro2000 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6-zen1, NixOS, 24.11 (Vicuna), 24.11pre642660.a71e967ef369`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322023
