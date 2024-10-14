From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Mon, 14 Oct 2024 14:06:45 +0000
Message-ID: <340722.rc1799583654@nixpkgs.nixlore.dev>
In-Reply-To: <340722.patch.24bf6e9cb897@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.patch.24bf6e9cb897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1799583654
X-GitHub-Login: nikstur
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

Shouldn't then the /sysroot/etc mount unit have these settings as well?
