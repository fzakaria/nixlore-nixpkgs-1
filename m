From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 15:49:31 +0000
Message-ID: <340722.rc1803382004@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1799583654@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1799583654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1803382004
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -34,12 +34,30 @@
> [...]
> -            what = "/sysroot${config.system.build.etcMetadataImage}";
> +            what = "/etc-metadata-image";
>              type = "erofs";
>              options = "loop";
> -            unitConfig.RequiresMountsFor = [
> -              "/sysroot/nix/store"
> +            unitConfig = {
> +              # Since this unit depends on the nix store being mounted, it cannot

Done.
