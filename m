From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Mon, 22 Apr 2024 20:54:28 +0000
Message-ID: <301039.rc1575348069@nixpkgs.nixlore.dev>
In-Reply-To: <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575348069
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    hexStr = mkOptionType {
> +      name = "hexStr";
> +      description = "hexadecimal value represented as string";
> +      descriptionClass = "noun";
> +      check = x: str.check x && builtins.match "[0-9a-f]+" x != null;

In line with https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575343406, something like this:

```suggestion
      check = x:
        str.check x
        && builtins.match "[0-9a-f]+" x != null
        # Usually hex digits are used to represent bytes.
        # A single hex digit only represents half a byte,
        # so if we have an odd number, it's likely a mistake.
        && mod (stringLength x) 2 == 0;
```

Writing this, I'm actually not sure if it's worth doing this, the error message when you get the type wrong is really not very helpful in such a case.
