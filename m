From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Wed, 02 Apr 2025 16:09:51 +0000
Message-ID: <395160.rc2025169719@nixpkgs.nixlore.dev>
In-Reply-To: <395160.rc2023261220@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.rc2023261220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2025169719
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1208,6 +1208,102 @@ rec {
> [...]
> +
> +    `attrs`
> +
> +    : Attribute set to map over.
> +
> +    # Type
> +    ```
> +    mapAttrsToListRecursiveCond :: ([String] -> AttrSet -> Bool) -> ([String] -> a -> b) -> AttrSet -> [b]

It doesn’t work on values that are not attribute sets. `mapAttrsToList` will call `attrNames` on the value, which will throw an error for non‐set values.

I could add an assertion to make the function more user friendly.
