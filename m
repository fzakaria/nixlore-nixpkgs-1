From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 19:01:27 +0000
Message-ID: <307068.rc1661435167@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1661275650@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1661275650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661435167
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -131,6 +131,7 @@ let
>  
>        # Copy udev.
>        copy_bin_and_libs ${udev}/bin/udevadm
> +      cp ${lib.getLib udev.kmod}/lib/libkmod.so* $out/lib

That's for the `modprobe` binary.
