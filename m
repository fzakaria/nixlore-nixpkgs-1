From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codec2: fix pkg-config file, split outputs
Date: Wed, 30 Apr 2025 17:15:52 +0000
Message-ID: <403036.rc2069136694@nixpkgs.nixlore.dev>
In-Reply-To: <403036.patch.32f80f808c30@nixpkgs.nixlore.dev>
References: <403036@nixpkgs.nixlore.dev> <403036.patch.32f80f808c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403036#discussion_r2069136694
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
> @@ -40,10 +52,18 @@ stdenv.mkDerivation rec {
> [...]
> +    # Swap keyword order to satisfy SWIG parser
> +    ''
> +      sed -r -i 's/(\<_Complex)(\s+)(float|double)/\3\2\1/' $dev/include/$pname/freedv_api.h
> +    ''
> +    +
> +      # generated cmake module is not compatible with multiple outputs
> +      ''
> +        substituteInPlace $dev/lib/cmake/codec2/codec2-config.cmake --replace \

Use `--replace-fail`
```suggestion
        substituteInPlace $dev/lib/cmake/codec2/codec2-config.cmake --replace-fail \
```
