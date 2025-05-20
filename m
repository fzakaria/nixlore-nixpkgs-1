From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Tue, 20 May 2025 14:43:47 +0000
Message-ID: <406555.rc2098169464@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2095008286@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2095008286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2098169464
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -882,14 +882,15 @@ let
> [...]
>            else
>              import ../development/ocaml-modules/janestreet {
> -            };
> +            }
> +        );
>  
> -        janeStreet_0_15 =
> +        janeStreet_0_15 = lib.recurseIntoAttrs (

The intention is that it gets checked by ci and no longer has an eval breaking change.
