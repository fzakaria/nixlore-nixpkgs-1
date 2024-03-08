From: "miyoku157" <miyoku157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm Wayland resolution problem on multiple screen with different resolution
Date: Fri, 08 Mar 2024 12:00:48 +0000
Message-ID: <294260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294260
X-GitHub-Login: miyoku157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On my Nixos configuration, I tried to enable the option
`Services.xserver.displayManager.Sddm.wayland.enable=true`
I'm using plasma 6 and hyprland which are both Wayland.
I've two monitor , one 1920x1080@60 and one 2560x1440@144.
And when Wayland Is enable I have a cropped sddm which doesn't allow me to choose my desktop.
I tried to disconnect one of the screen by executing a script which turn of one screen thanks to xrandr and the option:
`Services.xserver.displayManager.setupCommands`
But the problem is still here (but one of my screen is correctly disconnected)
The only way to fix it was to set Wayland to false and use X again

### Expected behavior
Sddm printed correctly on both screen and getting access to the list of desktop manager
### Screenshots
![IMG_20240308_125538](https://github.com/NixOS/nixpkgs/assets/11454487/96d49749-e54b-4925-9204-b699248e0961)

### Notify maintainers
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.7.7-zen1, NixOS, 24.05 (Uakari), 24.05.20240306.9df3e30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gig8j85kj7ybjy3ksn6k3aich8j2k59y-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294260
