From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs: allow overriding logs
Date: Wed, 21 Feb 2024 09:07:27 +0000
Message-ID: <290291.rc1497140530@nixpkgs.nixlore.dev>
In-Reply-To: <290291.patch.0103c333d62f@nixpkgs.nixlore.dev>
References: <290291@nixpkgs.nixlore.dev> <290291.patch.0103c333d62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290291#discussion_r1497140530
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1032,7 +1032,9 @@ let
>  
>      mccs = callPackage ../development/ocaml-modules/mccs { };
>  
> -    mdx = callPackage ../development/ocaml-modules/mdx { };
> +    mdx = callPackage ../development/ocaml-modules/mdx {
> +      logs = logs.override { jsooSupport = false; lwtSupport = false; };

The intent of the override might be easy to guess but I'd be more confident with a comment.
