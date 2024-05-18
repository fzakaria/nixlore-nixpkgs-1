From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:34:53 +0000
Message-ID: <290715.rc1605900064@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.444b9863a94d@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.444b9863a94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605900064
X-GitHub-Login: SuperSandro2000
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

Maybe we should uplift this to a wrapper like buildNpmPackage to avoid having to inherit so many variables here
