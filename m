From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: save memory by building without debug symbols
Date: Tue, 25 Feb 2025 12:08:39 +0000
Message-ID: <384790.rc1969640309@nixpkgs.nixlore.dev>
In-Reply-To: <384790.rc1967933041@nixpkgs.nixlore.dev>
References: <384790@nixpkgs.nixlore.dev> <384790.rc1967933041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384790#discussion_r1969640309
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
> @@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-e3IW8D4aLU6d36ErUHDUDiXF1lN4HCn5OCX6GwaT3iQ=";
>    };
>  
> +  # Disable debug symbols in release builds
> +  # The debug symbols are stripped afterwards anyways, and building with them requires extra memory
> +  postPatch = ''
> +    substituteInPlace Cargo.toml --replace-fail "debug = true" "#debug = true"

There's already two matches for `debug =`, I think a patch would be more safe.
