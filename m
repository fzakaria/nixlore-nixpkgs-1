From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Wed, 17 Jul 2024 07:26:20 +0000
Message-ID: <323866.rc1680558573@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1679897137@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1679897137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1680558573
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,31 +51,139 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    NIX_VCPKG_WRITABLE_PATH=$(get_vcpkg_path)
> +
> +    ${lib.concatMapStringsSep "\n" ({ env, default, ... }: ''${env}=''${${env}-"${default}"}'') argsWithDefault}
> +
> +    export PATH="${lib.makeBinPath runtimeDeps}''${PATH:+":$PATH"}"
> +
> +    ARGS=( "$@" )

This seems to be an issue indeed. `$ARRAY` only yields the first element of the array, while `${ARRAY[@]}` yields all elements. I seem to have overlooked it for `FINAL_NONMODIFIED_ARGS`, making it so only the first of the non-special arguments are forwarded from the wrapper. I'll push a fix. Does it resolve the overlay issues as well?
