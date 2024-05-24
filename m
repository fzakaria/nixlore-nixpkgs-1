From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ebusd service argument passing
Date: Fri, 24 May 2024 21:24:20 +0000
Message-ID: <309517.rc1614038183@nixpkgs.nixlore.dev>
In-Reply-To: <309517.patch.9c9c3848d41d@nixpkgs.nixlore.dev>
References: <309517@nixpkgs.nixlore.dev> <309517.patch.9c9c3848d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309517#discussion_r1614038183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -90,7 +90,16 @@ rec {
> [...]
> +              [ (mkOptionName k) (lib.generators.mkValueStringDefault {} v) ]
> +            else
> +              [ "${mkOptionName k}${optionValueSeparator}${lib.generators.mkValueStringDefault {} v}" ],
> +
> +    # how to separate an option from its flag;
> +    # by default, there is no separator, so option `-c` and value `5`
> +    # would become ["-c" "5"].
> +    # This is useful if the command requires equals, for example, `-c=5`.

Unfortunately this is currently not rendered in the reference manual. If you're interested in improving that, feel free to make a PR to move these into the doc comment above the function! Check out the part on 'function arguments' [here](https://github.com/NixOS/nixpkgs/tree/master/doc#documentation-conventions) to see the convention for that :)
