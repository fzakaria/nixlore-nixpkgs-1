From: "Luk45135" <Luk45135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not existing monitor attached. probably because of hyprland 0.40
Date: Wed, 22 May 2024 19:10:21 +0000
Message-ID: <313762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313762
X-GitHub-Login: Luk45135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apparently my system is registering a new Monitor that doesn't exist.
If i press SUPER+3 (my shortcut to switch to/create new workspace in hyprland) it creates a workspace on a non existent third monitor.

### Steps To Reproduce
Steps to reproduce the behavior:
I have no idea what exactly caused it. But it may have to do with the new hyprland update. As i just updated my flakes and 0.40 seems to bring major changes.

### Expected behavior
A clear and concise description of what you expected to happen.
Only register actually existing monitors.

### Additional context
Add any other context about the problem here.
Hyprland version frabbbfs6xqpghqf01y3gdk9845522fm-hyprland-0.40.0-unstable-2024-05-12
```console
  ~ ❯ hyprctl version                                                                                                                                                                                        5s
Hyprland, built from branch  at commit 2ccd45a84475fab46c6fecd2fe226d3173104743 dirty ().
Date: 2024-05-12
Tag: , commits: 

flags: (if any)
```
```console
  /sys/class/drm ❯ ll
lrwxrwxrwx    - root 22 Mai 20:43  card0 -> ../../devices/platform/simple-framebuffer.0/drm/card0
lrwxrwxrwx    - root 22 Mai 20:43  card0-Unknown-1 -> ../../devices/platform/simple-framebuffer.0/drm/card0/card0-Unknown-1
lrwxrwxrwx    - root 22 Mai 20:43  card1 -> ../../devices/pci0000:00/0000:00:03.1/0000:22:00.0/drm/card1
lrwxrwxrwx    - root 22 Mai 20:43  card1-DP-1 -> ../../devices/pci0000:00/0000:00:03.1/0000:22:00.0/drm/card1/card1-DP-1
lrwxrwxrwx    - root 22 Mai 20:43  card1-DVI-D-1 -> ../../devices/pci0000:00/0000:00:03.1/0000:22:00.0/drm/card1/card1-DVI-D-1
lrwxrwxrwx    - root 22 Mai 20:43  card1-HDMI-A-1 -> ../../devices/pci0000:00/0000:00:03.1/0000:22:00.0/drm/card1/card1-HDMI-A-1
lrwxrwxrwx    - root 22 Mai 20:44  renderD128 -> ../../devices/pci0000:00/0000:00:03.1/0000:22:00.0/drm/renderD128
.r--r--r-- 4.1k root 22 Mai 20:59  version
```
```console
  ~ ❯ hyprctl monitors
Monitor DVI-D-1 (ID 0):
	1920x1080@60.00000 at 0x0
	description: Acer Technologies X223HQ LFG0C0224010
	make: Acer Technologies
	model: X223HQ
	serial: LFG0C0224010
	active workspace: 1 (1)
	special workspace: 0 ()
	reserved: 0 36 0 0
	scale: 1.00
	transform: 0
	focused: yes
	dpmsStatus: 1
	vrr: 0
	activelyTearing: false
	disabled: false
	currentFormat: XRGB8888
	availableModes: 1920x1080@60.00Hz 1440x900@59.89Hz 1280x800@59.81Hz 1152x864@75.00Hz 1024x768@70.07Hz 1024x768@60.00Hz 800x600@60.32Hz 800x600@56.25Hz 640x480@59.94Hz

Monitor HDMI-A-1 (ID 1):
	1920x1080@60.00000 at 1920x0
	description: Ancor Communications Inc VS278 DBLMQS015612
	make: Ancor Communications Inc
	model: VS278
	serial: DBLMQS015612
	active workspace: 2 (2)
	special workspace: 0 ()
	reserved: 0 36 0 0
	scale: 1.00
	transform: 0
	focused: no
	dpmsStatus: 1
	vrr: 0
	activelyTearing: false
	disabled: false
	currentFormat: XRGB8888
	availableModes: 1920x1080@60.00Hz 1920x1080@59.94Hz 1920x1080@59.99Hz 1920x1080@50.00Hz 1600x1200@60.00Hz 1680x1050@59.95Hz 1280x1024@75.03Hz 1280x1024@60.02Hz 1440x900@59.89Hz 1280x960@60.00Hz 1366x768@59.79Hz 1152x864@75.00Hz 1280x720@60.00Hz 1280x720@59.94Hz 1280x720@50.00Hz 1024x768@75.03Hz 1024x768@70.07Hz 1024x768@60.00Hz 800x600@75.00Hz 800x600@72.19Hz 800x600@60.32Hz 800x600@56.25Hz 720x576@50.00Hz 720x480@59.94Hz 640x480@75.00Hz 640x480@72.81Hz 640x480@59.94Hz 640x480@59.93Hz

Monitor Unknown-1 (ID 2):
	1024x768@59.99900 at 3840x0
	description: 
	make: 
	model: 
	serial: 
	active workspace: 4 (4)
	special workspace: 0 ()
	reserved: 0 36 0 0
	scale: 1.00
	transform: 0
	focused: no
	dpmsStatus: 1
	vrr: 0
	activelyTearing: false
	disabled: false
	currentFormat: Invalid
	availableModes: 1024x768@60.00Hz
```
Also i use a Nvidia GTX 1050ti
NVIDIA-SMI 535.154.05             Driver Version: 535.154.05   CUDA Version: 12.2

### Notify maintainers

@wozeparrot
@fufexan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05.20240521.3eaeaeb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/57rsy3z79kvxah2l4j13bjwpsgxkbhby-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313762
