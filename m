From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:12:00 +0000
Message-ID: <307068.rc1661275650@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661275650
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -131,6 +131,7 @@ let
>  
>        # Copy udev.
>        copy_bin_and_libs ${udev}/bin/udevadm
> +      cp ${lib.getLib udev.kmod}/lib/libkmod.so* $out/lib

Fun fact: `CONFIG_MODPROBE_PATH`, when the kernel is built, controls what this path is.
