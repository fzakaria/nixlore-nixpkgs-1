From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Sat, 18 Oct 2025 19:38:19 +0000
Message-ID: <406555.rc2442568895@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.5a83fc7432b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2442568895
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
> @@ -81,10 +81,12 @@ let
>          version = "8.06.15";
>          sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
>        };
> +      broken = mkNewParam {
> +        version = null;
> +        sha256 = null;
> +      };

I'm unsure about setting these to `null` here. I think we had that in a different PR lately (was it about postgresqlPackages.age?). Is it not enough to just mark this as broken and not more?
