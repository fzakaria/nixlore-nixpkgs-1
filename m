From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: install default config files
Date: Fri, 18 Oct 2024 15:31:03 +0000
Message-ID: <349091.rc1806689022@nixpkgs.nixlore.dev>
In-Reply-To: <349091.patch.45c0b3e9e546@nixpkgs.nixlore.dev>
References: <349091@nixpkgs.nixlore.dev> <349091.patch.45c0b3e9e546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349091#discussion_r1806689022
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -77,6 +77,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  makeFlags = [
> +    "prefix=$(out)"
> +    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
> +  ];
> +
> +  # Use default stdenv installPhase, not the buildRustPackage one.
> +  installPhase = "installPhase";

Just curious, was there any reason to do this over `dontCargoInstall = true`? (asking since I'd done the latter, but I don't think that should be different from what you ended up doing)
