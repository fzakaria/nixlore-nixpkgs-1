From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 17:22:57 +0000
Message-ID: <406555.rc2426922326@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426922326
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
> @@ -81,10 +81,12 @@ let
> [...]
> +        sha256 = null;
> +      };
>      };
> -  param =
> -    params.${lib.versions.majorMinor ocaml.version}
> -    or (throw "labltk is not available for OCaml ${ocaml.version}");
> +  param = params.${lib.versions.majorMinor ocaml.version} or params.broken;
>  in

@vbgl could you have a look at the 2nd commit, which uses a slightly different pattern to get rid of the throw?
