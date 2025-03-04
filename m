From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 20:43:53 +0000
Message-ID: <386368.r2658943173@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#pullrequestreview-2658943173
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64 UEFI real hardware. Works great. Needs testing on i686 UEFI/BIOS, x86_64 BIOS and/or UEFI w/CSM and aarch64 UEFI. Note for aarch64: U-Boot's UEFI implementation is not complete (only enough to boot GRUB, which is usually enough to boot Limine) and with vendor-specific forks and prebuilt U-Boot it's even worse, usually the UEFI implementation is not included or included but not tested. It's a good idea to test on devices with EDK2 or confirmed-working U-Boot EFI.

> Aside from the comment I just left, probably the last main feature I'd want that would be hard to stimulate on the Nix side would be specifying the wallpaper and font, which don't just need to be copied to the boot partition, but would also need to have their paths converted to the Limine format, complete with blake2b hash if specified as required. Thankfully these two files seem to be the only ones other than the config and the actual kernels/initrds that Limine wants to know the hash of.

This could be a follow-up PR, or not. I think it's OP's choice and this could be merged without support for wallpapers and fonts. I doubt it's too hard considering the hashing of kernels/initrds are already done. And hashes are not required if you don't pass the hash anyway (we should pass hashes if possible)

Reviewed-by: lzcunt <lzcunt@users.noreply.github.com>
