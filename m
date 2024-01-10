From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Wed, 10 Jan 2024 23:56:44 +0000
Message-ID: <273062.c1885945501@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1885945501
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
Is it expected behaviour?

> building '/nix/store/j8l6jd8n0z48ykxm2w85kybl92z86pah-nixos-system-nixos-24.05.20240110.1097a6b.drv'...
> $ sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- nix-env -p /nix/var/nix/profiles/system --set /nix/store/flihcv9sd6pd7vagiiga7mdbch4vp42j-nixos-system-nixos-24.05.20240110.1097a6b
> Using systemd-run to switch configuration.
> $ sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/flihcv9sd6pd7vagiiga7mdbch4vp42j-nixos-system-nixos-24.05.20240110.1097a6b/bin/switch-to-configuration switch
> Traceback (most recent call last):
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 439, in <module>
>     main()
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 427, in main
>     install_bootloader(args)
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 383, in install_bootloader
>     remove_old_entries(gens, entries)
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 303, in remove_old_entries
>     for disk_entry in disk_entries:
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 190, in scan_entries
>     yield DiskEntry.from_path(path)
>           ^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/8dldxq4bh9qy3vgaqnvq9hkpfwia0xdy-systemd-boot", line 94, in from_path
>     assert "sort-key" in entry_map
>            ^^^^^^^^^^^^^^^^^^^^^^^
> AssertionError
> warning: error(s) occurred while switching to the new configuration
