From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 21:02:47 +0000
Message-ID: <386368.rc1980225950@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1980113391@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1980113391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980225950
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

If we're gonna overwrite `default` and `defaultText` anyway, especially when there's logic involved with other options, `mkEnableOption` kinda obfuscates the logic behind the option when looking at the module source code. Sure, with `defaultText` overwritten this doesn't affect documentation; but I find myself looking through module sources on github semi-often, and when I look at an `mkEnableOption` I think of it as "disabled by default". I'm not against removing redundancy of course, just some personal preference. Feel free to ignore this comment, easier refactoring and eliminating redundancy is quite important.
