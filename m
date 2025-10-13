From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:29:48 +0000
Message-ID: <406555.rc2426207849@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426207849
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
> @@ -8,97 +8,94 @@
> [...]
> +      "4.14" = v6_6;
> +      "5.0" = v6_6;
> +      "5.1" = v6_6;
>      }
> -  else
> -    stdenv.mkDerivation {
> -      name = "ocaml${ocaml.version}-${pname}-${param.version}";
> +    .${ocaml.meta.branch} or v6_6;

Might as well remove all the lines above and rely on the `v6_6` fallback by default.
