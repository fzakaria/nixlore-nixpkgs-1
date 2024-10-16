From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 15:48:21 +0000
Message-ID: <340722.rc1803380220@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1799596282@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1799596282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1803380220
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -550,12 +560,50 @@ in {
> [...]
> +          unitConfig = {
> +            # See the comment on the mount unit for /run/etc-metadata
> +            DefaultDependencies = false;
> +            RequiresMountsFor = [
> +              "/sysroot"
> +            ];
> +          };
> +          requiredBy = [ "initrd-fs.target" ];

Done.
