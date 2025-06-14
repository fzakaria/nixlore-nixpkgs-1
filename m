From: "azzz23" <azzz23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: home-assistant container fails to probe zigbee usb coordinator
Date: Sat, 14 Jun 2025 22:57:03 +0000
Message-ID: <416817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416817
X-GitHub-Login: azzz23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Tested on the same machine with live usb (Debian) and everything works, only different variable is docker host system. The same issue on different machine with NixOS too.

Fails on both unstable and stable.

`dmesg` reports success (see log) and device is visible inside the container.

![Image](https://github.com/user-attachments/assets/542b0452-987d-40ef-8eab-b1c7a95fd5bb)

But probe fails.

![Image](https://github.com/user-attachments/assets/6d8b89dc-69d0-4291-ae0f-5984866906e3)

### Steps to reproduce

Run home assistant container
`docker run -p 8123:8123   --device /dev/ttyUSB0:/dev/ttyUSB0 -v /dev/serial/by-id:/dev/serial/by-id ghcr.io/home-assistant/home-assistant:stable `

and plug in zigbee coordinator (model is SONOFF Zigbee 3.0 USB Dongle Plus E (with currently newest official firmware, I tried older firmware too))

### Expected behaviour

home assistant is able to probe usb device

### Screenshots

_No response_

### Relevant log output
```console
[33609.702073] usb 1-3: USB disconnect, device number 3
[33609.702281] cp210x ttyUSB0: cp210x converter now disconnected from ttyUSB0
[33609.706499] cp210x 1-3:1.0: device disconnected
[33612.362328] usb 1-3: new full-speed USB device number 4 using xhci_hcd
[33612.513797] usb 1-3: New USB device found, idVendor=10c4, idProduct=ea60, bcdDevice= 1.00
[33612.513802] usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[33612.513805] usb 1-3: Product: Sonoff Zigbee 3.0 USB Dongle Plus V2
[33612.513807] usb 1-3: Manufacturer: Itead
[33612.513809] usb 1-3: SerialNumber: <serial number>
[33612.515986] cp210x 1-3:1.0: cp210x converter detected
[33612.525203] usb 1-3: cp210x converter now attached to ttyUSB0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11pre811203.d3d2d80a2191`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cqc0v97xrvc6pvy6lxvrk9ly0k3w1x8b-nixos/nixos`

### Notify maintainers

@offlinehacker @vdemeester @periklis @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416817
