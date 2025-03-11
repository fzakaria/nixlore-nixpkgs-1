From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: enable `nix-experimental` feature flag
Date: Tue, 11 Mar 2025 19:39:09 +0000
Message-ID: <384215.rc1990009876@nixpkgs.nixlore.dev>
In-Reply-To: <384215.patch.9918c46bd2c5@nixpkgs.nixlore.dev>
References: <384215@nixpkgs.nixlore.dev> <384215.patch.9918c46bd2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384215#discussion_r1990009876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -25,10 +29,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      pkg-config
> +    ];
> +
> +  buildFeatures = lib.optionals enableNixImport [ "nix-experimental" ];
> +
>    outputs = [
>      "out"
>      "nls"

The sed in preBuild should be a subsituteInPlace
