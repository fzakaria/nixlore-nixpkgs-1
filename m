From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi: Latest kernel grew larger (again) than U-Boot allows
Date: Sat, 18 May 2024 02:00:11 +0000
Message-ID: <300328.c2118583303@nixpkgs.nixlore.dev>
In-Reply-To: <300328@nixpkgs.nixlore.dev>
References: <300328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300328#issuecomment-2118583303
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same error ("ERROR: RD image overlaps OS image") on boot with my Pine64 RockPro64 running `linuxPackages_6_6` on nixos-unstable, and Tow Boot .

It manifested itself as u-boot falling back to an old boot entry, so it took me a while to notice it (on reboots, I would boot into older generations).

I found a NanoPI4S user, also a NixOS user, that has the same boot error: https://github.com/friendlyarm/uboot-rockchip/pull/11

What are our options?

1. Figure out why the kernel image has gotten larger, and try to reduce it
2. Apply https://github.com/friendlyarm/uboot-rockchip/pull/11/files to upstream u-boot, Tow-Boot, and/or NixOS's u-boot configs?
3. Anything else ... ?

When I have time, I'll work on figuring out which NixOS commit resulted in a larger kernel.
