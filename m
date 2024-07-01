From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 17:30:23 +0000
Message-ID: <292324.rc1661351245@nixpkgs.nixlore.dev>
In-Reply-To: <292324.r2151831550@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.r2151831550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1661351245
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/compress-drv.nix b/pkgs/build-support/compress-drv/compress-drv.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ...
> +  } @ args: let
> +    compressorMap = lib.filterAttrs (k: _: (lib.hasPrefix "compressor-" k)) args;
> +    compressCommands =
> +      map
> +      (ext: let
> +        prog = builtins.getAttr "compressor-${ext}" compressorMap;
> +      in "tee >(xargs -I{} -n1 -P$NIX_BUILD_CORES ${prog})")

Consider using the `-0` flag to `xargs`.
