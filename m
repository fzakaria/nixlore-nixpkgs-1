From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xone-dongle driver is not loading
Date: Tue, 30 Apr 2024 15:33:35 +0000
Message-ID: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ### Describe the bug
I'm trying to make xbox wireless dongle work, but nothing happens when I insert it.
I've tried numerous different configuration options to no avail.

On the other hand, it is loading on ubuntu 22.04 after a manual setup per official xone instructions.

Any help in finding ways to debug this is highly appreciated.
### Steps To Reproduce
Steps to reproduce the behavior:
1. `hardware.xone.enable = true;`
2. Reboot
3. Insert dongle

dmesg output:
```
[  140.121147] usb 1-3: new high-speed USB device number 8 using xhci_hcd
[  140.249135] usb 1-3: New USB device found, idVendor=045e, idProduct=02e6, bcdDevice= 1.00
[  140.249143] usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[  140.249146] usb 1-3: Product: XBOX ACC
[  140.249149] usb 1-3: Manufacturer: MediaTek Inc.
[  140.249151] usb 1-3: SerialNumber: 000000000
[  140.480506] usb 1-3: reset high-speed USB device number 8 using xhci_hcd
[  141.762680] usbcore: registered new interface driver xone-dongle
```

### Expected behavior
xone-dongle driver is properly loaded
dmesg output on ubuntu 22.04:
```
[70703.422904] usb 1-4: new high-speed USB device number 11 using xhci_hcd
[70703.573104] usb 1-4: New USB device found, idVendor=045e, idProduct=02e6, bcdDevice= 1.00
[70703.573127] usb 1-4: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[70703.573135] usb 1-4: Product: XBOX ACC
[70703.573141] usb 1-4: Manufacturer: MediaTek Inc.
[70703.573146] usb 1-4: SerialNumber: 000000000
[70703.727536] usb 1-4: reset high-speed USB device number 11 using xhci_hcd
[70703.898183] xone-dongle 1-4:1.0: xone_mt76_send_firmware: build=201703281033____
[70704.021915] xone-dongle 1-4:1.0: xone_mt76_init_radio: id=0x7612
[70704.030910] xone-dongle 1-4:1.0: xone_mt76_init_address: address=62:45:b4:e7:a4:ef
[70704.032532] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=1, power=32
[70704.033108] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=6, power=32
[70704.033656] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=11, power=32
[70704.034231] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=36, power=29
[70704.034744] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=40, power=29
[70704.035301] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=44, power=29
[70704.035804] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=48, power=29
[70704.036354] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=149, power=29
[70704.036856] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=153, power=29
[70704.037358] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=157, power=29
[70704.037901] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=161, power=29
[70704.038515] xone-dongle 1-4:1.0: xone_mt76_evaluate_channels: channel=165, power=29
[70704.038670] xone-dongle 1-4:1.0: xone_mt76_init_channels: channel=1
```

### Notify maintainers
@rhysmdnz 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.20240417.e402c3e`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/308028
