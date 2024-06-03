From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config seemed to set efiSysMountPoint to `/boot` isntead of `/boot/efi` in inappropriate situations
Date: Mon, 03 Jun 2024 08:40:53 +0000
Message-ID: <289848.c2144622714@nixpkgs.nixlore.dev>
In-Reply-To: <289848@nixpkgs.nixlore.dev>
References: <289848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289848#issuecomment-2144622714
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grerrg that looks to me like you haven't created an EFI System Partition, which is required for booting a system via UEFI (and systemd-boot only supports EFI). Try adding an ESP or switching to GRUB.

EDIT: though the graphical installer shouldn't have done that... Still, that's a different issue.
