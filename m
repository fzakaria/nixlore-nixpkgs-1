From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ebusd service argument passing
Date: Thu, 30 May 2024 07:18:06 +0000
Message-ID: <309517.rc1620112572@nixpkgs.nixlore.dev>
In-Reply-To: <309517.rc1614038183@nixpkgs.nixlore.dev>
References: <309517@nixpkgs.nixlore.dev> <309517.rc1614038183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309517#discussion_r1620112572
X-GitHub-Login: bobrippling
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

Thanks for the tip - would you mind taking a look at #315820? Also, do you have a link to the reference doc? I can't find where `cli.nix` appears when I've been searching
