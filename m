From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 13:57:14 +0000
Message-ID: <290715.rc1610014247@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605900064@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605900064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610014247
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -33,66 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      '';
> -
> -      dontConfigure = true;
> -      dontBuild = true;
> -      outputHashMode = "recursive";
> -      outputHash = "sha256-PogE8uf3W5cKSCqFHMz7FOvT7ONUP4FiFWGBgtk3UC8=";
> -    };
> +  pnpmDeps = pnpm_8.fetchDeps {

> Maybe we should uplift this to a wrapper like buildNpmPackage to avoid having to inherit so many variables here

That would be ideal, but I think this PR has a lot of value in its current form without such a function defined. In the meantime, perhaps the lack of an equivalent to `buildNpmPackage` for pnpnm should be noted in the docs, which I hope we'll write once this PR stabilizes.
