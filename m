From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Tue, 09 Apr 2024 17:51:33 +0000
Message-ID: <301039.rc1558083103@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551047599@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551047599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1558083103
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

Laws about types are useless if they don't apply to all of them. I don't see use getting rid of `either` or `coercedTo` anytime soon.

Classifying types might be useful, but it doesn't change the behavior, and it doesn't make the discussed change a non-breaking one, except for a weaker definition of non-breaking using some of that new terminology.

It'd be good to have some theory to refer to in discussions like this, but we have much lower hanging documentation fruit to prioritize.
