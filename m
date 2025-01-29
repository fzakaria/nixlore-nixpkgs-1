From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Wed, 29 Jan 2025 11:47:33 +0000
Message-ID: <369146.rc1933738707@nixpkgs.nixlore.dev>
In-Reply-To: <369146.rc1899145232@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev> <369146.rc1899145232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#discussion_r1933738707
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1094,6 +1094,44 @@ rec {
> [...]
> +    concatMapAttrsToList (name: value: [ name (name + value) ])
> +       { x = "a"; y = "b"; }
> +    => [ "x" "xa" "y" "yb" ]
> +    ```
> +
> +    :::
> +  */
> +  concatMapAttrsToList =

I think the name is kind of clear in fact. It's a `concat`, `map` takes `attrs` returns `list`. 

Cons:
- name long 
- name might suggest that is equivalent to the composition `concatMapAttrs` + `mapAttrsToList`, which is not true.

Maybe `concatMapToList` ?

Compare:

`concatMapAttrs` 
`concatMapToList`
while
`concatMap :: (a -> [b]) -> [a] -> [b]`
