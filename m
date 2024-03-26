From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Tue, 26 Mar 2024 15:41:38 +0000
Message-ID: <298680.rc1539520275@nixpkgs.nixlore.dev>
In-Reply-To: <298680.rc1538250524@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.rc1538250524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1539520275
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

@infinisil sounds good, but where? Both in the documentation and the warn message? One or the other?
