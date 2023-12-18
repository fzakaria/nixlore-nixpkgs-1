From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add DHCP option for systemd-initrd networking
Date: Mon, 18 Dec 2023 16:42:10 +0000
Message-ID: <274997.c1861006215@nixpkgs.nixlore.dev>
In-Reply-To: <274997@nixpkgs.nixlore.dev>
References: <274997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274997#issuecomment-1861006215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  Unrelated but I would still like to ask, whether and how do you configure Root on ZFS?

You've denounced GRUB elsewhere; but I can't find a reliable way to mirror systemd-boot on multiple disks.  Will NixOS-GRUB support still be maintained in the long-term so that separate bpool setups can still be booted?  My setup maybe garbage but I still would like to future-proof it.

https://github.com/ne9z/dotfiles-flake/blob/openzfs-guide/modules/boot/default.nix

And systemd-initrd support and systemd-boot support for LiveISO still seem to be missing.  Is this right?

于 2023年12月18日 GMT+01:00 下午4:48:01, Will Fancher ***@***.***> 写到:
>This is already a thing. If you have `networking.useDHCP = true` and `boot.initrd.network.enable = true`, then it will do like stage 2 does and auto-configure interfaces with DHCP. In fact, it's *literally* the same code.
>
>https://github.com/NixOS/nixpkgs/blob/552363205713fb589dde224a9e6f833a369c5bba/nixos/modules/tasks/network-interfaces-systemd.nix#L202-L208
>
>https://github.com/NixOS/nixpkgs/blob/552363205713fb589dde224a9e6f833a369c5bba/nixos/modules/tasks/network-interfaces-systemd.nix#L235-L240
>
>Note the difference between `boot.initrd.network.enable` and `boot.initrd.systemd.network.enable`. The former is more akin to `networking.useNetworkd` while the latter is more akin to `systemd.network.enable`. That is, `boot.initrd.network.enable` is meant to enable default network configuration, while `boot.initrd.systemd.network.enable` is meant to enable exact configuration.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/274997#issuecomment-1860864074
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
