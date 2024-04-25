From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Thu, 25 Apr 2024 15:02:27 +0000
Message-ID: <305847.rc1579653670@nixpkgs.nixlore.dev>
In-Reply-To: <305847.rc1579431392@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev> <305847.rc1579431392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#discussion_r1579653670
X-GitHub-Login: roberth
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

So more like a string prefix than a path prefix? That's also fine.
