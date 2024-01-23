From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure (cross-compiling): `usb-modeswitch` uses wrong `pkg-config`
Date: Tue, 23 Jan 2024 03:33:10 +0000
Message-ID: <283075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283075
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
* I'm trying to build an `aarch64-linux` host from `x86_64-linux`
* I've historically disabled the `hardware.usb-modeswitch` option whenever cross-compiling

However, it seems like a relatively simple program, merely limited by the good ole bare Makefile. And my aarch64 sbc would benefit from a wifi adapter that needs this module/package.

I was going to dive in and try to just make it a meson project, but then I realized we already carry a patch for the Makefile, so I figured I'd open this before I forget, in case I don't have time to dig in:

### Build log
```
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: unpackPhase
usb-modeswitch-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/m7vas4na0b0hbcf085mh7jpm978xfmgj-usb-modeswitch-2.6.0.tar.bz2
usb-modeswitch-aarch64-unknown-linux-gnu> source root is usb-modeswitch-2.6.0
usb-modeswitch-aarch64-unknown-linux-gnu> setting SOURCE_DATE_EPOCH to timestamp 1574975208 of file usb-modeswitch-2.6.0/make_string.sh
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: patchPhase
usb-modeswitch-aarch64-unknown-linux-gnu> applying patch /nix/store/fihsrgy4vak1xj37lcxlqkmijy4vyasq-configurable-usb-modeswitch.patch
usb-modeswitch-aarch64-unknown-linux-gnu> patching file Makefile
usb-modeswitch-aarch64-unknown-linux-gnu> patching file usb-modeswitch-upstart.conf
usb-modeswitch-aarch64-unknown-linux-gnu> patching file usb_modeswitch.sh
usb-modeswitch-aarch64-unknown-linux-gnu> patching file usb_modeswitch@.service
usb-modeswitch-aarch64-unknown-linux-gnu> patching file usb_modeswitch_dispatcher.tcl
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: configurePhase
usb-modeswitch-aarch64-unknown-linux-gnu> no configure script, doing nothing
usb-modeswitch-aarch64-unknown-linux-gnu> Running phase: buildPhase
usb-modeswitch-aarch64-unknown-linux-gnu> build flags: SHELL=/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash PREFIX=\$\(out\) ETCDIR=/etc USE_UPSTART=false USE_SYSTEMD=true SYSDIR=\$\(out\)/lib/systemd/system UDEVDIR=\$\(out\)/lib/udev
usb-modeswitch-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc -o usb_modeswitch usb_modeswitch.c -Wall -Wno-deprecated-declarations `pkg-config --libs --cflags libusb-1.0`
usb-modeswitch-aarch64-unknown-linux-gnu> /nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash: line 1: pkg-config: command not found
usb-modeswitch-aarch64-unknown-linux-gnu> In file included from usb_modeswitch.c:59:
usb-modeswitch-aarch64-unknown-linux-gnu> usb_modeswitch.h:26:10: fatal error: libusb.h: No such file or directory
usb-modeswitch-aarch64-unknown-linux-gnu>    26 | #include <libusb.h>
usb-modeswitch-aarch64-unknown-linux-gnu>       |          ^~~~~~~~~~
usb-modeswitch-aarch64-unknown-linux-gnu> compilation terminated.
usb-modeswitch-aarch64-unknown-linux-gnu> make: *** [Makefile:36: usb_modeswitch] Error 1
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

This is on the latest usb-modeswitch rev from 2019, from `nixos-unstable`: 612f97239e2cc474c13c9dafa0df378058c5ad8d

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283075
