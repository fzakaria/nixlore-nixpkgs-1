From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma via xrdp: keyboard layout issue
Date: Wed, 12 Jun 2024 18:32:47 +0000
Message-ID: <319356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319356
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Arrow keys (and some other keys) do not work in Plasma inside XRDP session. Specifically, in text fields entering "hello" and pressing Left Arrow does not move cursor to the left before 'o'. Down Arrow key seems to work as Enter.

Arrow keys work in XRDP, on the login screen Left Arrow does the right thing.

### Steps To Reproduce
```nix
  # Enable the X11 windowing system.
  # services.xserver.enable = true; - tried to uncomment that as well
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = { # removing and adding this whole section does not fix it
    layout = "us";
    variant = "";
    options = "grp:win_space_toggle";
  };

  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "startplasma-wayland";
  services.xrdp.openFirewall = true;
```
The RDP into the system (I am using Windows client).

### Expected behavior
Left Arrow key should move cursor to the left

### Screenshots
Works here
![image](https://github.com/NixOS/nixpkgs/assets/239520/5bcd6e1d-d5d5-4486-8a76-7690b49339b5)

Does not work here
![image](https://github.com/NixOS/nixpkgs/assets/239520/c5da88ea-3203-4b47-8c7b-1118762d23fd)

### Additional context
NixOS is installed in Hyper-V with GPU partitioning enabled, but AFAIK the driver for vGPU has not been set up, Plasma reports `llvmpipe`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.1358.47b604b07d1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319356
