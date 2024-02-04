From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Sun, 04 Feb 2024 15:53:37 +0000
Message-ID: <284551.rc1477348004@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1473572728@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1473572728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1477348004
X-GitHub-Login: roberth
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

In a module, the presence of `opt.type` would be guaranteed by `fixupOptionType`.
Calling that seems heavy-handed considering that this works, and is basically free, in terms of eval performance.
