From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 02 Apr 2024 20:25:23 +0000
Message-ID: <284551.rc1548563921@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540165362@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540165362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1548563921
X-GitHub-Login: infinisil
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

I generally prefer an about-equally-ugly-but-more-explicit `let _tags = tags; in let tags = f _tags;`, but this is fine too
