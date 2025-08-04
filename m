From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Mon, 04 Aug 2025 15:50:59 +0000
Message-ID: <405039.rc2251887743@nixpkgs.nixlore.dev>
In-Reply-To: <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2251887743
X-GitHub-Login: wolfgangwalther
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

This seems to take away these packages - they now appear as "removed" in the PR's summary.

Do we maybe need to recurse into `pkgs.darwin` as well?

Although... I see `darwin.xcode` as an addition.. maybe these removed packages only affect *some* of the platforms? Will have to dig into this...
