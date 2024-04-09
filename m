From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Tue, 09 Apr 2024 16:43:15 +0000
Message-ID: <301039.rc1557985818@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551047599@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551047599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1557985818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    hex = mkOptionType {
> +      name = "hex";
> +      description = "hexadecimal number";
> +      descriptionClass = "noun";
> +      check = x: str.check x && builtins.match "[0-9a-fA-F]+" x != null;

Counterexample for the "laws":

```nix
aType = coercedTo hexStr (v: { base16 = v; }) attrs;
bType = coercedTo base64Str (v: { base64 = v; }) attrs;
# counterexample for "laws"
aValues = ["0000"];
```

Specifically,the definition is valid for both types, swapping the either runs a different coercion ie the inequalityj
```nix
(either bType aType).merge aValues
  != (either aType bType).merge aValues
```

Counterexample for allowing prefix later, reusing the types:

```nix
values = ["0x00"];

```


This causes `(either aType bType).merge` to return `{ base16 = ... }` instead the current `{ base64 = ... }` attrset.
