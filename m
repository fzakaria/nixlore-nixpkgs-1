From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add gnat14Packages
Date: Sat, 03 Aug 2024 11:55:36 +0000
Message-ID: <313763.rc1702722746@nixpkgs.nixlore.dev>
In-Reply-To: <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
References: <313763@nixpkgs.nixlore.dev> <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313763#discussion_r1702722746
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -45,24 +66,35 @@ stdenv.mkDerivation rec {
> [...]
> -    ocamlPackages.yojson
> -    ocamlPackages.zarith
> -  ];
> +  ] ++ (with ocamlPackages; [
> +    ocamlgraph
> +    zarith
> +    ppx_deriving
> +    ppx_sexp_conv

re, sexplib, ocamlgraph, ppx_deriving and ppx_sexp_conv should be conditional on gnat 14, right?
