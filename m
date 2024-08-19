From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:30:27 +0000
Message-ID: <332752.rc1721646519@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721646519
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -61,18 +71,22 @@ let
> [...]
> +  ''
> +    mkdir $out
>  
> -  # cannot use lndir here, because it also symlinks directories,
> -  # which we do not need; we only need to symlink files.
> -  (cd ${drv}; find -L -type d -exec mkdir -p $out/{} ';')
> -  (cd ${drv}; find -L -type f -exec ln -s ${drv}/{} $out/{} ';')
> +    # cannot use lndir here, because it stop recursing at symlinks that point to directories

thanks
