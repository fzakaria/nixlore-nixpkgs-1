From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: enable `nix-experimental` feature flag
Date: Sat, 22 Feb 2025 13:05:23 +0000
Message-ID: <384215.rc1966512537@nixpkgs.nixlore.dev>
In-Reply-To: <384215.rc1966501415@nixpkgs.nixlore.dev>
References: <384215@nixpkgs.nixlore.dev> <384215.rc1966501415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384215#discussion_r1966512537
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -25,9 +29,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    nativeBuildInputs = [
>      python3
> -  ];
> +  ] ++ (if enableNixImport then [
> +    pkg-config
> +  ] else [ ]);
> +
> +  buildFeatures = if enableNixImport then [ "nix-experimental" ] else [ ];

thanks, pushed to reflect that
