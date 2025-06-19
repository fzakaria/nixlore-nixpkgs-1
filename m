From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 20:47:48 +0000
Message-ID: <391544.rc2157645991@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157645991
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1438,12 +1500,47 @@ let
> [...]
> +                        else
> +                          def.value;
> +                    }
> +                  ) defs
> +                );
> +              in
> +              if finalType.merge ? v2 then
> +                finalType.merge.v2 {

I believe we still don't handle `// { check; }` properly.
Could we add something like the following, with an accompanying improvement to `addCheck` that makes it work?

```suggestion
                throwIf (!finalType.check?allowMergeV2) "A type that uses `merge.v2` was extended with a custom check function after the fact, using `//`. This is not supported anymore. Use `types.addCheck` instead."
                finalType.merge.v2 {
```
