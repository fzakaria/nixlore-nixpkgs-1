From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:32:01 +0000
Message-ID: <332752.rc1721648188@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721648188
X-GitHub-Login: motiejus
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

curious, why use lib over builtin?
