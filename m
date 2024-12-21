From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: saned network daemon non-functional with USB scanner
Date: Sat, 21 Dec 2024 20:13:51 +0000
Message-ID: <361981.c2558227620@nixpkgs.nixlore.dev>
In-Reply-To: <361981@nixpkgs.nixlore.dev>
References: <361981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361981#issuecomment-2558227620
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly I don't get your issue because my printer matches this udev rule from systemd: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules:86
```
SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{ID_USB_INTERFACES}=="*:0701??:*", GROUP="lp"
```
which changes the group of the printer to lp, and the scanner user belongs to the lp group.

I can reproduce the issue by removing the `scanner` user from the `lp` group
