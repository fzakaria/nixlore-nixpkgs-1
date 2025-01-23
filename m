From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.gogol{,*}: unbreak
Date: Thu, 23 Jan 2025 15:40:17 +0000
Message-ID: <368578.rc1927194853@nixpkgs.nixlore.dev>
In-Reply-To: <368578.rc1926685869@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev> <368578.rc1926685869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578#discussion_r1927194853
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3060,6 +3060,11 @@ let
>      (overrideCabal (drv: { src = gogolSrc; }) drv).overrideAttrs (_oldAttrs: {
>        sourceRoot = "${gogolSrc.name}/${dir}";
>      });
> +  isGogolService = name: lib.hasPrefix "gogol-" name && name != "gogol-core";
> +  gogolServices = lib.filter isGogolService (lib.attrNames super);
> +  gogolServiceOverrides = (lib.foldl' (acc: name:
> +    acc // { "${name}" = setGogolSourceRoot "lib/services/${name}" super.${name}; }
> +  ) {}) gogolServices;

Thanks 👍 wasn't aware about getAttrs. Looks a lot cleaner now.
