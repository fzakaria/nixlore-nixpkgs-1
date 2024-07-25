From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Thu, 25 Jul 2024 21:46:31 +0000
Message-ID: <284135.rc1692173631@nixpkgs.nixlore.dev>
In-Reply-To: <284135.rc1673153777@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.rc1673153777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1692173631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -93,7 +95,7 @@ in
>        machine.wait_for_unit("multi-user.target")
>  
>        machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
> -      machine.succeed("grep 'sort-key nixos' /boot/loader/entries/nixos-generation-1.conf")
> +      machine.succeed("grep 'sort-key nixor-default' /boot/loader/entries/nixos-generation-1.conf")

Looks like this is on purpose:
```
[root@bernie:~]# cat /boot/loader/entries/nixos-generation-208.conf
title NixOS
version Generation 208 NixOS Vicuna 24.11.20240725.3d0bda0 (Linux 6.9.10), built on 2024-07-25
linux /EFI/nixos/zdyjg9hmh9xrssl4bk55ws79vr9clh1y-linux-6.9.10-bzImage.efi
initrd     /EFI/nixos/z61f18hhpavf7xqxvgal3gh1qy40bbf7-initrd-linux-6.9.10-initrd.efi
options init=/nix/store/5i8knq7i2dp7q2kacjwr30f047kxvrnz-nixos-system-bernie-24.11.20240725.3d0bda0/init nohibernate root=fstab splash loglevel=4
machine-id 893c3816533c45ac939653b7816f8a18
sort-key nixos
[root@bernie:~]#

[root@bernie:~]# cat /boot/loader/entries/nixos-generation-209+3.conf
title NixOS
version Generation 209 NixOS Vicuna 24.11.20240725.3d0bda0 (Linux 6.9.10), built on 2024-07-25
linux /EFI/nixos/zdyjg9hmh9xrssl4bk55ws79vr9clh1y-linux-6.9.10-bzImage.efi
initrd   /EFI/nixos/z61f18hhpavf7xqxvgal3gh1qy40bbf7-initrd-linux-6.9.10-initrd.efi
options init=/nix/store/bnrbgjbbzb8a4kb27v2ycs9p033ar88i-nixos-system-bernie-24.11.20240725.3d0bda0/init nohibernate root=fstab splash loglevel=4
machine-id 893c3816533c45ac939653b7816f8a18
sort-key nixor-default
```
r < s
