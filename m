From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 26 Mar 2024 22:15:35 +0000
Message-ID: <284551.rc1540174585@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1473572728@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1473572728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540174585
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

I'd rather avoid introducing additional instances of `unspecified`. That should be deprecated. I think a call to `fixupOptionType` is fine, it's going to make deprecation of `unspecified` easier.

Alternatively I'd also be fine with starting requiring `type`'s under `attrTag` only for now, so like

```suggestion
        substSubModules = m: attrTagWith { tags = mapAttrs (n: opt: opt // { type = (opt.type or (throw "type is required")).substSubModules m; }) tags; };
```
