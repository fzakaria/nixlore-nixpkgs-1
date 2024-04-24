From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 08:11:03 +0000
Message-ID: <305999.rc1577472052@nixpkgs.nixlore.dev>
In-Reply-To: <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577472052
X-GitHub-Login: nikstur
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

I don't believe this is the right abstraction. You still need an `fstab` or `gpt-auto` for this to work because `systemd-veritysetup-generator` only opens `dm` devices. It doesn't mount anything and indeed you could configure your mounts with either the fstab or gpt-auto when you use dm-verity.
