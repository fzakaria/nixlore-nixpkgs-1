From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 04 Apr 2024 10:08:35 +0000
Message-ID: <284551.rc1551386269@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1473572728@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1473572728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1551386269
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

I've removed `substSubModules` because without `getSubmodules`, this turns out to be dead code anyway.
So I've found while trying to test it.

I don't think `getSubmodules` is feasible to implement, because we don't have a single set of modules to return, let alone put back with `substSubModules`

I'll be happy to do something about this later if we find some sub-optimal generated docs.
