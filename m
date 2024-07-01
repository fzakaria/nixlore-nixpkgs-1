From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 17:25:45 +0000
Message-ID: <292324.rc1661347094@nixpkgs.nixlore.dev>
In-Reply-To: <292324.r2151831550@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.r2151831550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1661347094
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/compress-drv.nix b/pkgs/build-support/compress-drv/compress-drv.nix
> @@ -0,0 +1,184 @@
> [...]
> +    formatsbar = builtins.concatStringsSep "|" formats;
> +  in
> +    runCommand "${drv.name}-compressed" {} ''
> +      mkdir $out
> +      ${xorg.lndir}/bin/lndir ${drv}/ $out/
> +
> +      find -L $out -type f -regextype posix-extended \
> +        -iregex '.*\.(${formatsbar})' | \

Consider using the `-print0` flag
