From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Wed, 02 Apr 2025 13:34:40 +0000
Message-ID: <395160.rc2024844209@nixpkgs.nixlore.dev>
In-Reply-To: <395160.rc2023261220@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.rc2023261220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2024844209
X-GitHub-Login: hsjobeki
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

At least in your tests it is. You could add `assert isAttrs`. Did you try what happens if the user passes something else?

Roberts suggestion should really be:

```suggestion
    mapAttrsToListRecursiveCond :: ([String] -> a -> Bool) -> ([String] -> a -> b) -> a -> [b]
```

Using `a` as a type-variable. So you see that both the first and the second function receive the `a` that was passed as third argument. Its only a convention and those rules are not written down yet.
