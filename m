From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Fri, 12 Jul 2024 21:38:17 +0000
Message-ID: <323866.rc1676484292@nixpkgs.nixlore.dev>
In-Reply-To: <323866.patch.746e20e83a10@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.patch.746e20e83a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1676484292
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,31 +51,139 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      else
> +          echo "/tmp"
> +      fi
> +    }
> +
> +    NIX_VCPKG_WRITABLE_PATH=$(get_vcpkg_path)
> +
> +    ${lib.concatMapStringsSep "\n" ({ env, default, ... }: ''${env}=''${${env}-"${default}"}'') argsWithDefault}

If I'm not mistaken, this expression is repeated thrice and should be extracted to a function
