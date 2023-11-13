From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fromHexString
Date: Mon, 13 Nov 2023 01:37:07 +0000
Message-ID: <266705.rc1390550199@nixpkgs.nixlore.dev>
In-Reply-To: <266705.patch.c9b2ebf3f4b6@nixpkgs.nixlore.dev>
References: <266705@nixpkgs.nixlore.dev> <266705.patch.c9b2ebf3f4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266705#discussion_r1390550199
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +467,17 @@ rec {
> [...]
> +
> +    fromHexString "FF" => 255
> +
> +    fromHexString (builtins.hashString "sha256" "test") => 9223372036854775807
> +  */
> +  fromHexString = value:
> +  let
> +    parsed = builtins.fromTOML "v=0x${value}";

We should make sure to check for the limits of this approach. I recommend a single `builtins.match "^[0-9a-fA-F]{,<maximum>}$" value` to validate there's no invalid characters and not too many (fill in <maximum>). The current length limit should also be documented as a warning in the docs (see [here](https://github.com/NixOS/nixpkgs/tree/master/doc#admonitions)), with a note that it could get increased in the future.
