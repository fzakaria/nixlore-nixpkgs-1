From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Sat, 18 Oct 2025 19:42:59 +0000
Message-ID: <406555.rc2442570310@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2442570310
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

I had not looked at these in detail the last time, when they were still part of the big commit.

I'm not happy about these plain attrsets. Why even inherit version pname and name? This is not a derivation, so will never be listed by `nix-env -qa`. I doubt that `meta.broken` will actually do much here.

Luckily, we recently had #427222. So I think we can just remove the whole `if` stuff and always do the first branch, aka `callPackage`?
