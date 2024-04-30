From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: enable Raspberry Pi's mini UART console
Date: Tue, 30 Apr 2024 02:26:02 +0000
Message-ID: <306814.c2084223044@nixpkgs.nixlore.dev>
In-Reply-To: <306814@nixpkgs.nixlore.dev>
References: <306814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306814#issuecomment-2084223044
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops yes, sorry, I did mean tty**S**#.

The kernel documentation linked here, and other parts elsewhere about serial are **heavily** outdated, and actually wrong in some places. For example, the maximum is erroneous, many devices use a higher baud rate (i.e. all/most rockchip).

> The behavior is more complicated when the same device type is defined more times. In this case, there are the following two rules:
>
>   1. The output will appear only on the first device of each defined type.

Also noting that, same example SoC, most rockchip hardware will use `ttyS2` as the preferred console. The expectation is that if the console isn't ttyS0, the `extlinux.conf` file can be edited manually to set an appropriate console temporarily (think of it as if you hit `e` to edit the cmdline in GRUB).

(From the linked documentation)

> If no console device is specified, the first device found capable of acting as a system console will be used. At this time, the system first looks for a VGA card and then for a serial port. So if you don’t have a VGA card in your system the first serial port will automatically become the console.

Outdated! The answer is: *it depends*.

Sadly, there is no real good answer to that conundrum in DT-land. Setting no `console=` values uses `/chosen/stdout` in the device tree, but this breaks display output. Only setting `tty0` doesn't make the kernel use the serial console otherwisely. So to *improve* defaults, something needs to be picked. `ttyS0` is the least worst option, by default.


> neither kernel messages or login prompts would show up (but u-boot messages do show up, maybe a systemd issue?).

U-Boot runs before the kernel and thus those cmdline arguments are involved. It has its own semantics.

I'm not sure what it is that you are observing though. Normally the defaults *should* have been working fine for the usual Raspberry Pi serial outputs... :thinking: 

EDIT: Oh right, it's the whole thing about the two UARTs on the same pins on Raspberry Pi hardware. *sigh*.
