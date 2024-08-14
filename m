From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 09:57:44 +0000
Message-ID: <324911.r2237702702@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#pullrequestreview-2237702702
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic work!

I tried deploying `08641fb` on my spare testing device (i7-9700K with B360M chipset, NixOS booted via EFI), and everything works with the exception of the systemd unit `xendriverdomain.service` which was left there with a failed status (exited with `1`, no logs available through `journalctl` aside from a sudden exit). This does not prevent me from creating and booting DomUs though.

Things I've tried:
- Build the system with `virtualisation.xen.enable = true;` and options in `dom0Resources` set to appropriate values.
- Build another NixOS image and dump that into an LVM LV, boot it as a PVH guest with grub-pvh, and interact with it via `xl console`
- Boot the same thing as a PV guest, with grub-pv.
- Boot the same thing as an HVM guest, and VNC into it to make sure everything works.

Seeing Xen not being a broken state in Nixpkgs/NixOS anymore is truly a piece of awesome news for someone like me, whose infrastructure relies on NixOS and Xen at the same time. Really looking forward to running this in production in the near future, though I want to apologize that I might not have enough knowledge to understand every line of the PR.

Feel free to ping me if further testings are needed.
