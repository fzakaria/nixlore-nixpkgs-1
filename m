From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Thu, 25 Apr 2024 15:14:45 +0000
Message-ID: <305847.rc1579686321@nixpkgs.nixlore.dev>
In-Reply-To: <305847.rc1579431392@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev> <305847.rc1579431392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#discussion_r1579686321
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -5,8 +5,12 @@ let
> [...]
>  
> -  lib-docs = import ./doc-support/lib-function-docs.nix {
> +  lib-docs = import ./doc-support/generate-function-docs.nix {
>      inherit pkgs nixpkgs;
> +    library = pkgs.lib;
> +    src = ../lib;
> +    name = "nixpkgs-lib-docs";
> +    prefix = "lib";

Isn't that what you requested in https://github.com/nix-community/nixdoc/issues/119? Or did I understand it wong?

This now depends on which one gets merged earlier. Ideally, we would merge this PR first https://github.com/nix-community/nixdoc/pull/122 to support empty prefixes with the default prefix="lib.". 

The problem is, that if we change the prefix delimiter in the wrong way. The manual will not build because the heading IDs on the manual change.

If we merge this one first, we are in a deadlock. Where we must implement a backwards compatible migration in nixdoc.
