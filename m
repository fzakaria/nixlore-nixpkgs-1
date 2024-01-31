From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 31 Jan 2024 22:47:33 +0000
Message-ID: <284551.rc1473572728@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1473572728
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -613,6 +618,95 @@ rec {
> [...]
> +              "${lib.showOption prefix}" =
> +                tagOption // {
> +                  loc = prefix ++ [ tagName ];
> +                  definitions = [];
> +                };
> +            })
> +            tags;
> +        substSubModules = m: attrTagWith { tags = mapAttrs (n: opt: opt // { type = (opt.type or types.unspecified).substSubModules m; }) tags; };

The `types.unspecified` looks odd here, is that necessary or can we avoid it?
