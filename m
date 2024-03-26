From: "Oddly" <Oddly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell fails to load evdi driver with displaylink
Date: Tue, 26 Mar 2024 10:05:35 +0000
Message-ID: <299141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299141
X-GitHub-Login: Oddly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've got a Thinkpad dock with a displayport connected display, connected to my laptop via USB-C. When connecting this display, it shows up in settings with the right resolutions and available settings, but the display does not receive any input.
When looking in journalctl, when plugging in the USB-C cable, you can see that MESA-LOADER fails to load the evdi driver which could explain the above issue.

I'm running NixOS on the unstable channel with Gnome on Wayland. I installed the Displaylink drivers and am using my discrete Nvidia card in my laptop exclusively (turned off igpu and blacklisted i915). I'm using the latest kernel.

Xrandr shows the following when the dock is connected:
$ xrandr --listactivemonitors 
Monitors: 2
 0: +*eDP-1 2560/340x1600/220+0+0  eDP-1
 1: +DVI-I-1 3440/800x1440/340+2560+0  DVI-I-1

$ xrandr --listproviders 
Providers: number : 0


### Steps To Reproduce
Steps to reproduce the behavior:
1. Start up Gnome in Wayland
2. Plug in the USB-C cable to the dock.
3. Watch the monitor go on, to go off again with "no signal".

### Expected behavior
The monitor connected through the dock should just work.

### Screenshots (logging)
These are the relevant logs from journalctl output:

mrt 26 10:32:17 SC-X1 kernel: evdi: [I] (card1) Opened by Task 8130 (DesktopManagerE) of process 8118 (.DisplayLinkMan)
mrt 26 10:32:17 SC-X1 kernel: evdi: [I] (card1) Added i2c adapter bus number 8
mrt 26 10:32:17 SC-X1 kernel: evdi: [I] (card1) Connected with Task 8130 (DesktopManagerE) of process 8118 (.DisplayLinkMan)
mrt 26 10:32:17 SC-X1 kernel: evdi: [I] (card1) Connector state: connected
mrt 26 10:32:17 SC-X1 kernel: evdi: [I] (card1) Connector state: connected
mrt 26 10:32:17 SC-X1 .gnome-shell-wr[7215]: g_hash_table_steal_extended: assertion 'hash_table != NULL' failed
mrt 26 10:32:17 SC-X1 gnome-shell[7215]: MESA-LOADER: failed to open evdi: /run/opengl-driver/lib/dri/evdi_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
mrt 26 10:32:17 SC-X1 .gnome-shell-wr[7215]: Failed to initialize accelerated iGPU/dGPU framebuffer sharing: Not hardware accelerated
mrt 26 10:32:17 SC-X1 .gnome-shell-wr[7215]: Created gbm renderer for '/dev/dri/card1'
mrt 26 10:32:17 SC-X1 .gnome-shell-wr[7215]: Failed to allocate onscreen framebuffer for /dev/dri/card1: Failed to allocate surface

### Additional context


### Notify maintainers
@drupol @illustris 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05pre601756.44d0940ea560`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299141
