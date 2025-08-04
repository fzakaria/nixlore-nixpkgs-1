From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Mon, 04 Aug 2025 20:30:46 +0000
Message-ID: <405039.rc2252522987@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251887743@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251887743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2252522987
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -419,16 +417,8 @@ let
> [...]
> -        #rPackages = packagePlatforms pkgs.rPackages;
> +        # Fails CI in its current state
>          ocamlPackages = { };
> -        perlPackages = { };
> -
> -        darwin = packagePlatforms pkgs.darwin // {
> -          xcode = { };
> -        };

wired is already marked as recurse into.

https://github.com/NixOS/nixpkgs/blob/ab2c6b9618734cdb7000da419dda63c07811ab3e/pkgs/top-level/all-packages.nix#L10796
