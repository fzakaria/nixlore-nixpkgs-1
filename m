From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 20 Jul 2024 17:03:05 +0000
Message-ID: <292324.rc1685503665@nixpkgs.nixlore.dev>
In-Reply-To: <292324.rc1676886457@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.rc1676886457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1685503665
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +        | xargs -0 -P$NIX_BUILD_CORES -I{} ${prog}
> +    '';
> +  formatsPipe = builtins.concatStringsSep "|" formats;
> +in
> +  runCommand "${drv.name}-compressed" {} ''
> +    mkdir $out
> +    (cd ${drv}; find -L -type d -exec mkdir -p $out/{} ';')
> +    (cd ${drv}; find -L -type f -exec ln -s ${drv}/{} $out/{} ';')

It's not bad per se -- it's just part of the the `xorg` world, and replacing it with something that's natively in the `stdenvNoCC` is both simpler and requires less learning.
