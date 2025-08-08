From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Fri, 08 Aug 2025 10:25:09 +0000
Message-ID: <405039.rc2262567957@nixpkgs.nixlore.dev>
In-Reply-To: <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2262567957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -419,16 +417,8 @@ let
> [...]
> -        #emacsPackages = packagePlatforms pkgs.emacsPackages;
> -        #rPackages = packagePlatforms pkgs.rPackages;
> +        # Fails CI in its current state
>          ocamlPackages = { };
> -        perlPackages = { };
> -
> -        darwin = packagePlatforms pkgs.darwin // {
> -          xcode = { };

To counter the removal of `xcode = { }`, we should set its `meta.hydraPlatforms = [ ]`. xcode requires a custom download and can never be built by hydra.
