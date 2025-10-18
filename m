From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Sat, 18 Oct 2025 19:51:31 +0000
Message-ID: <406555.rc2442573082@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2442570310@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2442570310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2442573082
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -469,16 +469,30 @@ let
> [...]
>            else
> -            throw "dune_2 is not available for OCaml ${ocaml.version}";
> +            {
> +              inherit (pkgs.dune_2) version pname name;
> +              meta = pkgs.dune_2.meta // {
> +                broken = true;
> +              };
> +            };

as i added those other packages depended on those specific attr key to exist
