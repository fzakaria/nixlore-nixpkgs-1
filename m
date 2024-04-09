From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Tue, 09 Apr 2024 17:06:03 +0000
Message-ID: <301039.rc1558029027@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551047599@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551047599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1558029027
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

Oh yeah, I guess I haven't explained it fully, but that's exactly the intended point of this, because it would allow us to reason about which types should be allowed as `either` arguments and which shouldn't. And indeed your example sounds like something that shouldn't be allowed, so it seems to work. In practice we might introduce a typeclass/interface/trait hierarchy for the types and requiring `either` arguments to be of a certain typeclass/interface/trait. And given this requirement on either's argument, the law should hold.
