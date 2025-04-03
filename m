From: "satr14washere" <satr14washere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thinkfan: "thinkpad_acpi doesn't seem to support fan_control" when its enabled
Date: Thu, 03 Apr 2025 11:58:24 +0000
Message-ID: <395739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395739
X-GitHub-Login: satr14washere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have a Thinkpad L450 and previously i was using Arch Linux with it and thinkfan worked perfectly fine on it. When I switched to NixOS i keep getting the error `ERROR: Module thinkpad_acpi doesn't seem to support fan_control` even tho the kernel mod had both `fan_control` and `experimental` set to `1`. I wasn't getting this issue at all on Arch Linux.

### Steps to reproduce

Use my config [with this line enabled](https://github.com/SX-9/nix-conf/blob/master/hardware/thinkpad.nix#L28): https://github.com/SX-9/nix-conf (use flake #thinkpad)
With UEFI Thinkpad L450 if its model specific issue

### Expected behaviour

thinkfan to start normally

### Screenshots

![Image](https://github.com/user-attachments/assets/c8e2bd1e-48c9-4a75-9941-ea6b65679908)

### Relevant log output

```console
Apr 03 18:47:21 thinkpad-l450 systemd[1]: thinkfan.service: Scheduled restart job, restart counter is at 2.
Apr 03 18:47:21 thinkpad-l450 systemd[1]: Starting thinkfan 1.3.1...
Apr 03 18:47:21 thinkpad-l450 thinkfan-pre-start[36991]: rmmod thinkpad_acpi
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[36991]: rmmod sparse_keymap
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[36991]: rmmod battery
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[36991]: rmmod platform_profile
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[36991]: rmmod nvram
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[37003]: insmod /run/booted-system/kernel-modules/lib/modules/6.14.0-rc3/kernel/drivers/input/sparse-keymap.ko.xz
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[37003]: insmod /run/booted-system/kernel-modules/lib/modules/6.14.0-rc3/kernel/drivers/acpi/battery.ko.xz
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[37003]: insmod /run/booted-system/kernel-modules/lib/modules/6.14.0-rc3/kernel/drivers/acpi/platform_profile.ko.xz
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[37003]: insmod /run/booted-system/kernel-modules/lib/modules/6.14.0-rc3/kernel/drivers/char/nvram.ko.xz
Apr 03 18:47:22 thinkpad-l450 thinkfan-pre-start[37003]: insmod /run/booted-system/kernel-modules/lib/modules/6.14.0-rc3/kernel/drivers/platform/x86/thinkpad_acpi.ko.xz experimental=1 fan_control=1 fan_control=1
Apr 03 18:47:22 thinkpad-l450 thinkfan[37007]: ERROR: Module thinkpad_acpi doesn't seem to support fan_control
Apr 03 18:47:22 thinkpad-l450 systemd[1]: thinkfan.service: Control process exited, code=exited, status=1/FAILURE
Apr 03 18:47:22 thinkpad-l450 systemd[1]: thinkfan.service: Failed with result 'exit-code'.
Apr 03 18:47:22 thinkpad-l450 systemd[1]: Failed to start thinkfan 1.3.1.
```

### Additional context

Values of:
`/sys/module/thinkpad_acpi/parameters/experimental`: `1`
`/sys/module/thinkpad_acpi/parameters/fan_control`: `Y` 

I already tried removing and adding the `thinkpad_acpi` in the system via `modprobe`
I already tried searching for a solution in the `nixpkgs` issues page

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-rc3, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@domenkozar @rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395739
