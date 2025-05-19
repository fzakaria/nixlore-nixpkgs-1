From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 19 May 2025 07:15:36 +0000
Message-ID: <406555.rc2095002500@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.9f5b62ff6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2095002500
X-GitHub-Login: vbgl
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

This seems redundant (see how `liftJaneStreet` is defined and use.
