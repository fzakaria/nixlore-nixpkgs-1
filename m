From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Fri, 06 Jun 2025 19:10:21 +0000
Message-ID: <308395.rc2132764823@nixpkgs.nixlore.dev>
In-Reply-To: <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2132764823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +  fetchcab =
> +    args:
> +    let
> +      src = fetchurl args;
> +    in
> +    runCommand "source-cab" { nativeBuildInputs = [ cabextract ]; } ''
> +      cabextract ${src} -d $out
> +    '';

Could we use postFetch inside of fetchurl to extract the files?
