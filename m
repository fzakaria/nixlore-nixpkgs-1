From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Mon, 04 Nov 2024 20:27:08 +0000
Message-ID: <344327.rc1828338424@nixpkgs.nixlore.dev>
In-Reply-To: <344327.rc1825661847@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.rc1825661847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1828338424
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -409,24 +590,44 @@ in {
> [...]
> +          '';
> +        })
> +      ]
> +      ++ (mapAttrsToList (winVersion: cfg: {
> +        "windows_${winVersion}.conf" = ''
> +          title ${cfg.title}
> +          efi /${edk2ShellEspPath}
> +          options -nointerrupt -nomap -noversion ${cfg.efiDeviceHandle}:EFI\Microsoft\Boot\Bootmgfw.efi

If you add `boot.loader.systemd-boot.edk2-uefi-shell.enable = true;` to your config and boot into the edk2 shell, and then run `map -c` first and then for each of the device handles run  `ls HD0c1:\EFI`, do the paths show up as case-sensitive then?
