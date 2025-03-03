From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Mon, 03 Mar 2025 16:41:17 +0000
Message-ID: <377007.rc1977836626@nixpkgs.nixlore.dev>
In-Reply-To: <377007.rc1929895475@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev> <377007.rc1929895475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007#discussion_r1977836626
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -577,7 +577,10 @@ rec {
>        name = "pathInStore";
>        description = "path in the Nix store";
>        descriptionClass = "noun";
> -      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
> +      # Note: `contentAddressed = true` derivations don't have a storeDir prefix:
> +      # nix-repl> hello.outPath
> +      #   "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab"
> +      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*|/[A-Za-z0-9]{52}.*" (toString x) != null;

I prepared a proposal at #386774.
