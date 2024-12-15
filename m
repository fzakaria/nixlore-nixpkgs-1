From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Sun, 15 Dec 2024 19:58:21 +0000
Message-ID: <355232.rc1885833467@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1885833467
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binexport/package.nix b/pkgs/by-name/bi/binexport/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    + lib.optionalString enableBinaryNinja ''
> +      mkdir -p $out/lib
> +      mv $out/binexport-prefix/binexport*_binaryninja.so $out/lib
> +    ''
> +    + lib.optionalString enableIDA ''
> +      mkdir -p $out/lib
> +      mv $out/binexport-prefix/binexport*_ida*.so $out/lib
> +    ''

Do the `*.so` mean the package is broken for darwin/windows when enabling those options? If so, maybe mark as broken already? Or if there are no binaries for those platforms, set the platforms conditionally?
