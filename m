From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 07 Apr 2024 13:36:14 +0000
Message-ID: <301039.rc1554977606@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551051037@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551051037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1554977606
X-GitHub-Login: roberth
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

> that's not happening as far as I'm aware.

:+1: and that's the right behavior for hex data (as opposed to a number, which wasn't clear before)
