From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Sun, 31 Aug 2025 09:45:28 +0000
Message-ID: <395160.rc2312371866@nixpkgs.nixlore.dev>
In-Reply-To: <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.patch.e5ac84e29c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2312371866
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1185,6 +1186,125 @@ rec {
> [...]
> +    ```nix
> +    mapAttrsToListRecursive (path: value: "${concatStringsSep "." path}=${value}")
> +      { n = { a = "A"; m = { b = "B"; c = "C"; }; }; d = "D"; }
> +    => [ "n.a=A" "n.m.b=B" "n.m.c=C" "d=D" ]
> +    ```
> +    :::
> +  */
> +  mapAttrsToListRecursive = f: set: mapAttrsToListRecursiveCond (path: set: true) f set;

nit, maybe:

```suggestion
  mapAttrsToListRecursive = mapAttrsToListRecursiveCond (_: _: true);
```
