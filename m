From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Sat, 18 Oct 2025 20:18:10 +0000
Message-ID: <406555.rc2442586905@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2442586905
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
> @@ -82,9 +82,7 @@ let
>          sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
>        };
>      };
> -  param =
> -    params.${lib.versions.majorMinor ocaml.version}
> -    or (throw "labltk is not available for OCaml ${ocaml.version}");
> +  param = params.${lib.versions.majorMinor ocaml.version} or throw "labltk is not available for OCaml ${ocaml.version}";

This is missing some `()` around the throw - and then some treefmt.
