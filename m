From: "n8raid" <n8raid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Betaflight Configurator Can't Flash & Doesnt Ship Needed Udev Rules.
Date: Wed, 10 Apr 2024 16:06:24 +0000
Message-ID: <303151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303151
X-GitHub-Login: n8raid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Betaflight Configurator fails to flash firmware to my quadcopter, it looks like it will work, then when attempting to reboot the board in dfu mode, it hangs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.betaflight-configurator`
2. Open `betaflight-configurator` and plug in flight controller
3. Press the `Update Firmware` button
  3b. Press the `Auto Detect` button
  3c. `Load Firmware (Online)` button
  3d. `Flash Firmware` button 

### Expected behavior
The firmware should flash properly to the board.

### Additional context and Fix
I initally added my user to the `dialout` group in my nix config:
```nix
users.users."nate" = {
   ...
   extraGroups = [
      ...
      "dialout"
   ];
};
```
But during flashing, the configurator would surface an error asking if I had added the appropriate udev rules. After searching around, I ended up adding these udev rules to my nixos configuraton and rebooting:
```nix
        services.udev.extraRules = ''
            # DFU (Internal bootloader for STM32 and AT32 MCUs)
            SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", MODE="0664", GROUP="dialout"
            SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", MODE="0664", GROUP="dialout"
        '';
```
The betaflight docs say this is necessary for ubuntu and fedora systems, but the group is `plugdev`. It didn't seem like this was a group on my system (`getent group plugdev`) so I changed it to `dialout`, and that seemed to work!

Doing both of these fixed the problem for me, I can now flash firmware to my quad.

[betaflight linux setup instructions](https://betaflight.com/docs/development/usb-flashing#ubuntu)
[github gist on getting arduino serial to work](https://gist.github.com/CMCDragonkai/d00201ec143c9f749fc49533034e5009)
[nix help on adding custom udev rules](https://discourse.nixos.org/t/creating-a-custom-udev-rule/14569/3)

### Proposed Fix
Any way to automatically add the user to the appropriate group and the udev rules?
I know enough to tinker, but I'm not positive I would know how to do this in the package definition. I would love to learn though and possibly help maintain the configurator tool as well! I don't mean to be a bother at all, so if you don't have the bandwidth to fix this, at least there is a work around for anyone else that encounters this issue.

### Notify maintainers
wucke13@gmail.com
@wucke13

### Metadata
```console
nate in ~ λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303151
