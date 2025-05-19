From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 19 May 2025 07:19:18 +0000
Message-ID: <406555.rc2095008286@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2095008286
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -882,14 +882,15 @@ let
> [...]
>            else
>              import ../development/ocaml-modules/janestreet {
> -            };
> +            }
> +        );
>  
> -        janeStreet_0_15 =
> +        janeStreet_0_15 = lib.recurseIntoAttrs (

What’s the purpose of this change? The purpose of this sub-package-set is to support selected packages such as `bap` or `biocaml`. Requiring that it fully evaluates and build seems counter-productive to me.
