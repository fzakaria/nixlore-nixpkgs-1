From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 21:47:23 +0000
Message-ID: <298680.rc1538277295@nixpkgs.nixlore.dev>
In-Reply-To: <298680.rc1538250524@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.rc1538250524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1538277295
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1688,17 +1688,22 @@ rec {
> [...]
> +    mapCartesianProduct (x: "${toString x.a}${toString x.b}") { a = [1 2]; b = [3 4]; }
> +    => [ "13" "14" "23" "24" ]
> +    ```
>      :::
>    */
>    crossLists = warn
> -    "lib.crossLists is deprecated, use lib.cartesianProductOfSets instead."
> +    "lib.crossLists is deprecated, use lib.mapCartesianProduct instead."

The updated documentation shows how to migrate from `crossLists` to `mapCartesianProduct`, is it usually in both places (the warn message and the docs)? Happy to add it, it's been a while since I've contributed to nixpkgs :D
