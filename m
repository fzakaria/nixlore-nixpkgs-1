From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Sat, 24 Aug 2024 20:18:22 +0000
Message-ID: <331375.rc1730123111@nixpkgs.nixlore.dev>
In-Reply-To: <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev> <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#discussion_r1730123111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -872,6 +878,62 @@ rec {
> [...]
> +    `attrs`
> +
> +    : The arbitrary nesting of sets and lists to recursively collect from.
> +
> +    # Type
> +
> +    ```
> +    collect :: (AttrSet -> Bool) -> AttrSet -> [x]

```suggestion
    collectFromData :: (Any -> Bool) -> Any -> [Any]
```

It'd be good to repeat the word _data_ here, matching its use in
- https://github.com/NixOS/nixpkgs/pull/331384

(regarding `Any`, I don't think there's anything useful that can be conveyed in this type without producing lies about its generality)
