From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 17:17:59 +0000
Message-ID: <406555.rc2426908201@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2426207849@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2426207849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426908201
X-GitHub-Login: jopejoe1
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

Done
