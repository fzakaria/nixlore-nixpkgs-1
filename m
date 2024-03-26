From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Tue, 26 Mar 2024 10:50:59 +0000
Message-ID: <298680.rc1538998946@nixpkgs.nixlore.dev>
In-Reply-To: <298680.rc1538250524@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.rc1538250524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1538998946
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

If that's the case, do we use something like this for multi-line warning messages (using double `'` single quotes)?

```nix
 crossLists = warn ''
  lib.crossLists is deprecated, use lib.mapCartesianProduct instead.

  To migrate to `lib.mapCartesianProduct` we need to pass an attrset as input instead of a list:

  ```nix
  mapCartesianProduct (x: "${toString x.a}${toString x.b}") { a = [1 2]; b = [3 4]; }
  => [ "13" "14" "23" "24" ]
  \```
''
```
