From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Tue, 16 Jul 2024 18:37:13 +0000
Message-ID: <323866.rc1679889690@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1679848691@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1679848691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1679889690
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,31 +51,139 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    if [ "''${NIX_VCPKG_DEBUG_PRINT_ENVVARS-'false'}" = 'true' ]; then
> +      ${lib.concatMapStringsSep "\n" ({ env, ... }: "  " + ''echo "${env} = ''$${env}"'') argsWithDefault}
> +      echo ""
> +    fi
> +
> +    exec -a "$0" "${placeholder "out"}/bin/.vcpkg-wrapped" \
> +    ${lib.concatMapStringsSep "\n" ({ arg, env, ... }: "  " + ''${arg}="''$${env}" \'') argsWithDefault}
> +      "$FINAL_NONMODIFIED_ARGS"

Thanks for looking into it. I'll have a closer look soon to see if we can make the proposed changes work somehow
