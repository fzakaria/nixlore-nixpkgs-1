From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 01 Apr 2025 17:16:47 +0000
Message-ID: <395160.rc2023314908@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2023314908
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +      recurse = path:
> +        mapAttrsToList
> +          (name: value:
> +            if isAttrs value && cond (path ++ [ name ]) value
> +            then recurse (path ++ [ name ]) value
> +            else f (path ++ [ name ]) value);
> +    in
> +    flatten (recurse [ ] set);

This will flatten lists returned by `f`, despite what is suggested by the "type".
The flattening should be guided by the input structure, not the output structure, e.g. perform `concatLists` (exactly 1 layer) after `mapAttrsToList`. The result of `f` then has to be put into a singleton list. (Wrapping the result of `f` into something is unavoidable given these constraints, and `flatten` isn't an optimized primop (nor should it be because it's just not a very good function))
The correct behavior should be confirmed with a test.
