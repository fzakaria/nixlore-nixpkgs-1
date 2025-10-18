From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision: add report-url.patch
Date: Sat, 18 Oct 2025 20:22:36 +0000
Message-ID: <372283.rc2442588291@nixpkgs.nixlore.dev>
In-Reply-To: <372283.patch.f74d9a3c8ded@nixpkgs.nixlore.dev>
References: <372283@nixpkgs.nixlore.dev> <372283.patch.f74d9a3c8ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372283#discussion_r2442588291
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
> @@ -17,7 +17,14 @@ buildFHSEnv {
> [...]
> -    [ pkgs.envision-unwrapped ]
> +    [
> +      (pkgs.envision-unwrapped.overrideAttrs (finalAttrs: {
> +        patches = (finalAttrs.patches or [ ]) ++ [
> +          # Add link to tracking issue when there's a missing dependency
> +          ./report-url.patch
> +        ];
> +      }))

IMO this should be part of `envision-unwrapped` and merely conditional with a derivation arg (something like `withWrapperPatches`)
