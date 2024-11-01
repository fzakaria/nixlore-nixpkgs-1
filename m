From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Fri, 01 Nov 2024 10:09:56 +0000
Message-ID: <344327.rc1825661847@nixpkgs.nixlore.dev>
In-Reply-To: <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1825661847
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

Shouldn't this have been `bootmgfw.efi`, lowercase? I know the ESP is *usually* case insensitive, but there have definitely been cases where that wasn't true, whether that's because of buggy firmware or custom UEFI FS drivers.
