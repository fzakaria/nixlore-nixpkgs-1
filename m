From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:40:08 +0000
Message-ID: <332752.rc1716035109@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1711792518@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1711792518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716035109
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -65,14 +73,22 @@ let
> [...]
> -  (cd $out; ${xorg.lndir}/bin/lndir ${drv})
> +runCommand "${drv.name}-compressed"
> +  (
> +    {
> +      nativeBuildInputs = [ xorg.lndir ];
> +    }
> +    // (lib.optionalAttrs (drv ? pname) { inherit (drv) pname; })
> +    // (lib.optionalAttrs (drv ? version) { inherit (drv) version; })

There's an answer in the commit text of 5938ef4cff5a88997cd6d3421e35a3d14fed20e6:

> This is required to overwrite to use a compressed version of nextcloud in services.nextcloud.package because the module accesses version
