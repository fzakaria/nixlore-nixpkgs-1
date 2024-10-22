From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgresql-libpq-configure: unbreak
Date: Tue, 22 Oct 2024 11:47:05 +0000
Message-ID: <350404.rc1810571017@nixpkgs.nixlore.dev>
In-Reply-To: <350404.rc1810475896@nixpkgs.nixlore.dev>
References: <350404@nixpkgs.nixlore.dev> <350404.rc1810475896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350404#discussion_r1810571017
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1336,6 +1336,18 @@ self: super: {
> [...]
> +  postgresql-libpq-pkgconfig =
> +    lib.pipe
> +      super.postgresql-libpq-pkgconfig
> +      [ # Requires pkg-config to build.
> +        (addBuildTool pkgs.pkg-config)
> +        # Requires libpq and libssl to build.
> +        (addExtraLibraries [ pkgs.postgresql pkgs.openssl ])
> +      ];

Makes sense, thanks!  Fixed in bad5f8d
