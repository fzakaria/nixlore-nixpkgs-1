From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Fri, 05 Apr 2024 19:41:57 +0000
Message-ID: <301039.rc1554207118@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551051037@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551051037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1554207118
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
> [...]
>      };
>  
> +    hex = mkOptionType {
> +      name = "hex";
> +      description = "hexadecimal number";
> +      descriptionClass = "noun";
> +      check = x: str.check x && builtins.match "[0-9a-fA-F]+" x != null;
> +      merge = mergeEqualOption;

> We generally use lower case in the Nix ecosystem.

I'll remove the matching for uppercase letters

> 0x and # could be stripped (if allowed in the first place).

I wouldn't allow them in the first place, not sure what other people think.

> Leading zeroes should probably not be stripped, because the hex may be data instead of a number.

that's not happening as far as I'm aware.
