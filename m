From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 20:10:41 +0000
Message-ID: <386368.rc1980161602@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1980113391@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1980113391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980161602
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,217 @@
> [...]
> +
> +    forceMbr = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Force MBR detection to work even if the safety checks fail, use absolutely only if necessary!
> +      '';
> +    };

Only options that default to false should be converted to mkEnableOption, in my opinion.
