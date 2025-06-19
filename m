From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Thu, 19 Jun 2025 12:47:10 +0000
Message-ID: <413162.rc2156946391@nixpkgs.nixlore.dev>
In-Reply-To: <413162.patch.1434636117d0@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev> <413162.patch.1434636117d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#discussion_r2156946391
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -737,6 +737,118 @@ let
> [...]
> +                                value = singleDef;
> +                                file = def.file;
> +                              }
> +                            ]).mergedValue;
> +                        in
> +                        if optionalValue ? value then
> +                          {
> +                            value = optionalValue.value;

```suggestion
                            # Don't need to access these values, just need the keys
                            value = null;
```
