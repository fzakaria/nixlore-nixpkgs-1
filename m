From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Tue, 20 May 2025 14:45:05 +0000
Message-ID: <406555.rc2098172682@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2095002500@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2095002500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2098172682
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -825,7 +825,7 @@ let
>            else
>              null;
>  
> -        janeStreet =
> +        janeStreet = lib.recurseIntoAttrs (

Maybe looks redundant but its not.
