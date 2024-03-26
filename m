From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 26 Mar 2024 22:25:00 +0000
Message-ID: <284551.rc1540185427@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540185427
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -614,6 +620,102 @@ rec {
> [...]
> +                      #        Fortunately, it's only used for error messages, where a "relative" location is kinda ok.
> +                      #        It is also returned though, but use of the attribute seems rare?
> +                      [tagName]
> +                      [ (wrapOptionDecl a.tags.${tagName}) (wrapOptionDecl bOpt) ]
> +                    // {
> +                      # mergeOptionDecls is not idempotent in these attrs:
> +                      declarations = a.tags.${tagName}.declarations ++ bOpt.declarations;
> +                      declarationPositions = a.tags.${tagName}.declarations ++ bOpt.declarations;

This looks wrong :)
