From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Tue, 09 Apr 2024 13:23:11 +0000
Message-ID: <301039.rc1557624375@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551047599@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551047599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1557624375
X-GitHub-Login: infinisil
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

> That would require that for all `a` in `aValues`, `! bType.check a`, which isn't the case.

This is rather off-topic for this PR, but what's a valid counterexample?
