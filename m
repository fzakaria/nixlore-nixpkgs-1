From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.drbd: fix file collision
Date: Sun, 28 Apr 2024 20:24:03 +0000
Message-ID: <307550.rc1582369529@nixpkgs.nixlore.dev>
In-Reply-To: <307550.rc1582367277@nixpkgs.nixlore.dev>
References: <307550@nixpkgs.nixlore.dev> <307550.rc1582367277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307550#discussion_r1582369529
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -42,8 +42,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    for ko in $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/*.ko; do
> +    for ko in $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9/*.ko; do
>        xz --compress -6 --threads=0 $ko
> +      chmod 0444 $ko.xz

Hi Astro, i have updated the PR description and added some comments.
