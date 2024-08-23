From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Fri, 23 Aug 2024 22:15:07 +0000
Message-ID: <332752.rc1729564149@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1721648188@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1721648188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1729564149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -61,18 +71,22 @@ let
> [...]
>      assert validProg ext prog;
>      ''
> -      find -L $out -type f -regextype posix-extended -iregex '.*\.(${formatsPipe})' -print0 \
> +      find -L $out -type f -regextype posix-extended -iregex '.*\.(${formatsPipe})' ${extraFindOperands} -print0 \
>          | xargs -0 -P$NIX_BUILD_CORES -I{} ${prog}
>      '';
> -  formatsPipe = builtins.concatStringsSep "|" formats;
> +  formatsPipe = lib.concatStringsSep "|" formats;

In this case it makes really no difference but some lib functions contain backwards compatibility code like https://github.com/NixOS/nixpkgs/blob/c3ede4ac04162b29c0fecc2208c9ceac44eec32e/lib/deprecated/misc.nix#L211-L213 and it is easier to just use lib for everything.
