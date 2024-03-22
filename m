From: "adalisk-emikhaylov" <adalisk-emikhaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lightdm-gtk-greeter should use English layout on boot, not the one set in the installer
Date: Fri, 22 Mar 2024 06:25:46 +0000
Message-ID: <297958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297958
X-GitHub-Login: adalisk-emikhaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After choosing Xfce and a non-English keyboard layout in the installer, I get that layout on boot (in lightdm-gtk-greeter) instead of English, and unable to input a password in English.

### Steps To Reproduce

* Boot into the graphical installer (I used `nixos-gnome-23.11.5511.f091af045dff-x86_64-linux.iso` in VirtualBox).
* Choose Xfce as the DE.
* Choose a non-English layout (I chose Russian).
* Notice that this layout kicks in immediately - which looks like bad UX to me, since the username and password will usually be in English.
* Manually switch to English layout (the button in top-right corner).
* Set a password in English.
* Finish installation, boot.
* Notice that the custom non-English layout is enabled, and there's no way to switch to the English one. Hence no way to input the password, so you're locked out of the system.

### Expected behavior

The chosen layout shouldn't be enabled by default in lightdm-gtk-greeter, it should always use English.

This is what the other distros I tried are doing (some had this bug in the past, like Xubuntu, but fixed it since).

### Notify maintainers

@davidak @bobby285271 (pinging Lightdm maintainers, I hope this is correct)

### Metadata

```console
[holyblackcat@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5511.f091af045dff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297958
