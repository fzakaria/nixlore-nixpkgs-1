From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: revert install script to fix regression for certain firmware
Date: Sun, 25 May 2025 20:19:07 +0000
Message-ID: <410687.c2908060233@nixpkgs.nixlore.dev>
In-Reply-To: <410687@nixpkgs.nixlore.dev>
References: <410687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410687#issuecomment-2908060233
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I tried a different approach than you. which didn't work either.
> 
> https://github.com/JohnRTitor/nixpkgs/blob/1b490a0622aeb6efb6e5e21a738869833e159551/nixos/modules/system/boot/loader/limine/limine-install.py#L414-L435
> 
> Here's what I think is happening there: even if I manually specify the index of the previous limine bootnum like this:
> 
> ```
> sudo /nix/store/inm3z10x8vihcqnpw57if83fbl4x3h0s-efibootmgr-18/bin/efibootmgr -c -d /dev/nvme0n1 -p 6 -l /boot/EFI/limine/BOOTX64.EFI -L Limine --index 0006
> ```
> 
> it will not overwrite 0006 and instead create a new entry. which still ends up putting limine at the top of the boot order anyway.

Use -b / --bootnum instead of --index
