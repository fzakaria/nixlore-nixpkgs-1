From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch stopped working. "could not find any previously installed systemd-boot (but bootctl doesn't return 1)"
Date: Wed, 27 Dec 2023 03:08:59 +0000
Message-ID: <275365.c1869906190@nixpkgs.nixlore.dev>
In-Reply-To: <275365@nixpkgs.nixlore.dev>
References: <275365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1869906190
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various failed attempts to fix it by other means:

I copied the hardware configuration's filesystems./boot/efi section into filesystems./boot. I also noticed that my boot partition is not listed as vfat in KDE Partition manager, so I set `fsType = "fat32"` in both cases, also trying `fat`. Neither of these changes prevented the "File system "/boot" is not a FAT EFI System Partition (ESP) file system." error.

Confoundingly, on inspection, KDE Partition manager seems to have no concept of vfat and fat, while mount (which fsType goes to) seems to have no concept of fat16 distinct from fat32, so I don't know whether anything could be done here, nor what.
