From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Thu, 25 Apr 2024 13:00:17 +0000
Message-ID: <305847.rc1579431392@nixpkgs.nixlore.dev>
In-Reply-To: <305847.patch.d5493938db84@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev> <305847.patch.d5493938db84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#discussion_r1579431392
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

A am about to change this default in nixdoc. Can you change it to "lib." already here ?
