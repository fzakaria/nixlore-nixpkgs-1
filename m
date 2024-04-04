From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 04 Apr 2024 10:04:01 +0000
Message-ID: <284551.rc1551378705@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540161401@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540161401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1551378705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
> @@ -0,0 +1,113 @@
> [...]
> +    okChecks =
> +      assert config.intStrings.hello == { right = "hello world"; };
> +      assert config.intStrings.numberOne == { left = 1; };
> +      assert config.merged.negative == { nay = false; };
> +      assert config.merged.positive == { yay = 100; };
> +      assert config.merged.extensi-foo == { extensible = "foo"; };
> +      assert config.merged.extensi-bar == { extensible = "bar"; };
> +      # assert lib.foldl' (a: b: builtins.trace b a) true (lib.attrNames config.docs);

I've removed it. It doesn't test anything that isn't tested on the next line, and we don't need to print those things.
