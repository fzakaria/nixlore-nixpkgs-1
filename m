From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: improve filterAttrs
Date: Thu, 10 Oct 2024 21:51:55 +0000
Message-ID: <345547.rc1796138776@nixpkgs.nixlore.dev>
In-Reply-To: <345547.patch.1de8e072168d@nixpkgs.nixlore.dev>
References: <345547@nixpkgs.nixlore.dev> <345547.patch.1de8e072168d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345547#discussion_r1796138776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -644,8 +644,10 @@ rec {
> [...]
>      pred:
>      set:
> -    listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
> -
> +    let
> +      attrsToRemove = lib.concatMap (name: if pred name set.${name} then [ ] else [ name ]) (attrNames set);
> +    in
> +    builtins.removeAttrs set attrsToRemove;

```suggestion
    removeAttrs set (concatMap (name: if pred name set.${name} then [ ] else [ name ]) (attrNames set));
```

Avoids an additional thunk and some selections :)

You'll need to add `removeAttrs` to the `inherit (builtins)` at the top of this file though.
