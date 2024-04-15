From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sh hx` fails
Date: Mon, 15 Apr 2024 05:44:27 +0000
Message-ID: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since a few days, i can't run `kitty sh hx` on hyprland anymore. A window is created for a split second and then fails with `[glfw error 65544]: process_desktop_settings: failed with error: [org.freedesktop.DBus.Error.UnknownMethod] No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop`.

I'm using `hyprland` since september 2023 and it worked all the time until now (i have it on a keybind). This started to occur on hyprland 0.37.1 (but only after a while, not immediately). I waited for the update to 0.38.1 to become available on nixos-unstable but it shows the same behaviour.

As this used to work and only stopped working a few days ago, i suspect changes in Nixos to be the reason and not hyprland itself.

### Steps To Reproduce
1. Install hyprland with `programs.hyprland.enable = true;`
2. Run `kitty sh hx` in a hyprland session

### Expected behavior
The kitty window stays open with `hx` running.

### Additional context
Running `foot sh hx` shows the same behaviour without the error output so i think that `kitty` is not the problem.

https://github.com/NixOS/nixpkgs/pull/298896 appears not to be the reason for this problem.
### Notify maintainers
@fufexan @wineee @JohnRTitor @wozeparrot

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05pre611350.cfd6b5fc90b1`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/304186
