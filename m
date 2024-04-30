From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: enable Raspberry Pi's mini UART console
Date: Tue, 30 Apr 2024 01:30:18 +0000
Message-ID: <306814.c2084087858@nixpkgs.nixlore.dev>
In-Reply-To: <306814@nixpkgs.nixlore.dev>
References: <306814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306814#issuecomment-2084087858
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've changed the order to also allow kernel messages to be printed to the serial console.
> 
> This may break for other systems where `tty0` is the serial console. All in all, it is more common than `tty1`.

Maybe you mean `ttyS0` and `ttyS1`? By the [kernel docs](https://www.kernel.org/doc/html/latest/admin-guide/serial-console.html) the only affected system would be Tegra. And IIRC for some reasons, if I put `ttyS1` after `ttyS0` neither kernel messages or login prompts would show up (but u-boot messages do show up, maybe a systemd issue?). Not sure about Tegra though.

I think it may be better to have per-hardware modules for Raspberry Pi 3/4 aarch64 like `nixos/modules/installer/sd-card/sd-image-raspberrypi.nix`. Or we could enable serial-getty for all these chardevs.
