From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting dconf num-workspaces does nothing
Date: Tue, 30 Apr 2024 10:51:17 +0000
Message-ID: <307965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307965
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Despite setting num-workspaces to 1, the settings and the UI show four workspaces. Has this setting been renamed?

### Steps To Reproduce
Steps to reproduce the behavior:
1. [Set `(builtins.elemAt config.programs.dconf.profiles.user.databases 0).settings."org/gnome/desktop/wm/preferences".num-workspaces` (or some other database index) to `"1"`](https://gitlab.com/engmark/root/-/blob/e2349c640aa828e41b3d7c8a39d3054925b3fb6a/modules/gui.nix#L270-270).
2. `nixos-rebuild boot`
3. Reboot

### Expected behavior

There should be only one workspace.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/168301/61bdbe89-52ef-4b00-b5b7-01425a582c1e)

### Additional context

As you can see above, I also can't change the number of workspaces manually - the control is disabled.

Looking through `dconf dump /` doesn't reveal any other relevant workspace settings.

`dbus-launch gsettings get org.gnome.desktop.wm.preferences num-workspaces` reports `4`, while `dconf read /org/gnome/desktop/wm/preferences/num-workspaces` reports `'1'`.

### Notify maintainers


### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre617818.58a1abdbae32`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307965
