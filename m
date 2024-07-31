From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for devicetree entry
Date: Wed, 31 Jul 2024 16:11:39 +0000
Message-ID: <319422.c2260882613@nixpkgs.nixlore.dev>
In-Reply-To: <319422@nixpkgs.nixlore.dev>
References: <319422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319422#issuecomment-2260882613
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I'm testing this instead of my attempt in #331003.

I noticed there's a newline missing:

```
╰🡒  cat /tmp/sda1/loader/entries/nixos-generation-1.conf
title NixOS
version Generation 1 NixOS Vicuna 24.11.20240730.b3ef191 (Linux 6.10.0-next-20240725), built on 1970-01-06
linux /EFI/nixos/l6n5mwmryhawmrx3crs5ikwqx94y5igi-linux-6.10.0-next-20240725-Image.efi
initrd  /EFI/nixos/p16gw3jx2s49zyq71z4kwjvrhh5d8mmi-initrd-linux-6.10.0-next-20240725-initrd.efi
options init=/nix/store/r29fw33486lly64xfjhy7fcfvkn2gk06-nixos-system-sdxbootstrap-24.11.20240730.b3ef191/init clk_ignore_unused pd_ignore_unused efi=novamap root=fstab loglevel=4
machine-id 04151900790d4a23b84af8b95772a6bc
sort-key nixor-defaultdevicetree /EFI/nixos/qcom-x1e80100-lenovo-yoga-slim7x.dtb.efi
```

note how the `devicetree` line is appended to the `sort-key` line instead of being on its own line.

Otherwise, this is sharp, definitely nicer than my approach. I'd love to see something like this make it in.
