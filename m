From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 27 Mar 2024 00:48:30 +0000
Message-ID: <284551.rc1540293845@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540165362@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540165362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540293845
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -614,6 +620,102 @@ rec {
> [...]
> +                  );
> +                  declarationPositions = opt.declarationPositions or (
> +                    let pos = builtins.unsafeGetAttrPos n args.tags;
> +                    in if pos == null then [] else [ pos ]
> +                  );
> +                }
> +              ))
> +            args.tags;

I've shadowed the original `tags` binding from the argument to make sure we use the checked and normalized one below.
