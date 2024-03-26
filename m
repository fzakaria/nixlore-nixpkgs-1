From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid top-level `with ...;` in the OCaml packages in `pkgs/development/`
Date: Tue, 26 Mar 2024 09:34:55 +0000
Message-ID: <299056.rc1538881389@nixpkgs.nixlore.dev>
In-Reply-To: <299056.patch.12d8c9ba8050@nixpkgs.nixlore.dev>
References: <299056@nixpkgs.nixlore.dev> <299056.patch.12d8c9ba8050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299056#discussion_r1538881389
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocaml-top/default.nix b/pkgs/development/tools/ocaml/ocaml-top/default.nix
> @@ -1,6 +1,11 @@
>  { lib, fetchFromGitHub, ocamlPackages }:
>  
> -with ocamlPackages; buildDunePackage rec {
> +let
> +  inherit (lib) licenses maintainers;

This change is not motivated: there is no “top-level `with`” that is removed there.
