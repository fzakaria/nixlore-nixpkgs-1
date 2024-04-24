From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 09:13:23 +0000
Message-ID: <305999.rc1577564076@nixpkgs.nixlore.dev>
In-Reply-To: <305999.rc1577472052@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.rc1577472052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577564076
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -211,7 +216,7 @@ in {
>      };
>  
>      root = lib.mkOption {
> -      type = lib.types.enum [ "fstab" "gpt-auto" ];
> +      type = lib.types.enum [ "fstab" "gpt-auto" "verity" ];

It does mount stuff (see `roothash` in https://www.freedesktop.org/software/systemd/man/latest/systemd-veritysetup-generator.html), and it's incompatible with both `root=gpt-auto` and `root=fstab` unfortunately. I'd very much liked the latter to not be the case, but it is. 

Re "automatically mounting", also see [this Matrix discussion](https://matrix.to/#/!DBFhtjpqmJNENpLDOv:nixos.org/$WfP271DEhtCF47-AzBuos4kitpTA8IeO9r1HMHkOHls?via=nixos.org&via=matrix.org&via=tchncs.de).
