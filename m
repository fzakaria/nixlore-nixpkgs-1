From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Tue, 23 Apr 2024 23:54:03 +0000
Message-ID: <301039.rc1577032342@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1575348069@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1575348069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1577032342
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

I think the proper solution is to extend `.check` to allow custom error messages.

To move forward with this PR though, I don't really care about having this check or not. I'd like to leave this decision up to @Janik-Haag.
