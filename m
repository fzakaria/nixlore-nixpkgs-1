From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Mon, 22 Apr 2024 23:41:54 +0000
Message-ID: <301039.rc1575467723@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1575348069@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1575348069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575467723
X-GitHub-Login: roberth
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

Right, this only outputs a bool.
What if we check it in the merge function instead, like the other, good errors?
Technically that breaks `either hexStr x` for odd-length definitions, but that is probably ok in practice.

Perhaps the module system could invoke the merge function instead of producing a generic error message? Or falling back to the generic message if the merge evaluates (`if ! t.check v then seq merged (throw genericMsg) else merged`).
(Just an idea, not a request)
