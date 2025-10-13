From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:33:33 +0000
Message-ID: <406555.rc2426217139@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426217139
X-GitHub-Login: wolfgangwalther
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

Ah, I think this stuff explains my other question earlier. Maybe split this with the other change in a separate commit - otherwise it's almost impossible to see the connection between these two.
