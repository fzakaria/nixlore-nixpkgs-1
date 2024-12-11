From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Wed, 11 Dec 2024 14:15:55 +0000
Message-ID: <364239.rc1880275554@nixpkgs.nixlore.dev>
In-Reply-To: <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev> <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#discussion_r1880275554
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -250,69 +250,83 @@ in
> [...]
> +              mount --type overlay overlay \
> +                --options lowerdir=$tmpMetadataMount::${config.system.build.etcBasedir},${etcOverlayOptions} \
> +                /etc
> +            else
> +              # Mount the new /etc overlay to a temporary private mount.
> +              # This needs the indirection via a private bind mount because you
> +              # cannot move shared mounts.
> +              tmpEtcMount=$(TMPDIR="" mktemp --tmpdir=/tmp --directory -t nixos-etc.XXXXXXXXXX)

Here and above we force `TMPDIR` to empty to avoid an issue with this variable leaking into the chroot from outside when using nixos-install.
I didn't find a better way to fix this yet.

In any case, further down in this script we currently also assume that `TMPDIR=/tmp`, so we're not losing much currently.
