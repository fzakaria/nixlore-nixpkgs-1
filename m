From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Wed, 17 Jul 2024 20:30:24 +0000
Message-ID: <323866.rc1681696458@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1679897137@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1679897137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1681696458
X-GitHub-Login: gracicot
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

The updated version seems to work as expected. I approve the changes!
