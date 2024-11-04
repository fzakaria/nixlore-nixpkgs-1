From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Mon, 04 Nov 2024 21:04:32 +0000
Message-ID: <344327.rc1828387601@nixpkgs.nixlore.dev>
In-Reply-To: <344327.rc1825661847@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.rc1825661847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1828387601
X-GitHub-Login: ElvishJerricco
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

"Show up as case-sensitive" doesn't really make sense. FAT *does* store file names with their casing, and listing a directory will show the case that was used to create the files in it. It's just that accessing files will match file names case insensitively. And indeed, listing the `\EFI\Microsoft\Boot\` directory shows `bootmgr.efi` as all lower case, meaning that is how the file is actually stored, but I can also access the file no matter the case I use for the whole path.

Like I said, it's unlikely to be an issue because accessing FAT files is case insensitive. But some implementations don't do that correctly, and it's even possible to use case-sensitive file system drivers with EFI.
