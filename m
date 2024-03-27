From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Wed, 27 Mar 2024 09:55:20 +0000
Message-ID: <298680.rc1540781611@nixpkgs.nixlore.dev>
In-Reply-To: <298680.rc1538250524@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.rc1538250524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1540781611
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

Added an example in both places. Here's how it looks in the REPL:

![crossLists-deprecation](https://github.com/NixOS/nixpkgs/assets/443978/5bd6305a-eda8-44b9-afca-020b311bb465)

Let me know if you're happy with it, I'll proceed with getting the commits right as suggested.
