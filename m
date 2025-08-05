From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Tue, 05 Aug 2025 09:22:59 +0000
Message-ID: <405039.rc2253690008@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251887743@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251887743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2253690008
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

This seems to happen because the darwin stdenv uses `pkgs.darwin.overrideScope`. But since the `recurseIntoAttrs` just tacks on `// { recurseForDerivations = true; }` from the outside, this gets lost. We'll have to move this into the `makeScopeWithSplicing'` call in `pkgs/top-level/darwin-packages.nix`, I think.
