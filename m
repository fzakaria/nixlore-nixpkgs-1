From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Sat, 18 Oct 2025 20:16:31 +0000
Message-ID: <406555.rc2442586409@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2442586409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -467,18 +467,14 @@ let
>          dune_2 =
>            if lib.versionAtLeast ocaml.version "4.08" then
>              callPackage ../development/tools/ocaml/dune/2.nix { }
> -          else if lib.versionAtLeast ocaml.version "4.02" then
> -            pkgs.dune_2
>            else
> -            throw "dune_2 is not available for OCaml ${ocaml.version}";
> +            pkgs.dune_2;

I think we can simplify these to `dune_2 = callPackage ..`, because 4.08 and below have been removed entirely.
