From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Sun, 25 Aug 2024 02:04:22 +0000
Message-ID: <331375.rc1730195192@nixpkgs.nixlore.dev>
In-Reply-To: <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev> <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#discussion_r1730195192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -872,6 +878,62 @@ rec {
> [...]
> +  pred:
> +  attrs:
> +    if pred attrs then
> +      [ attrs ]
> +    else if isAttrs attrs then
> +      concatMap (recursiveCollect pred) (attrValues attrs)
> +    else if isList attrs then
> +      concatMap (recursiveCollect pred) attrs

```suggestion
  value:
    if pred value then
      [ value ]
    else if isAttrs value then
      concatMap (recursiveCollect pred) (attrValues value)
    else if isList value then
      concatMap (recursiveCollect pred) value
```
