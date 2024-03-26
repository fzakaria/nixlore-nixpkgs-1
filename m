From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 26 Mar 2024 22:01:43 +0000
Message-ID: <284551.rc1540161401@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.22d7f146a4b1@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.22d7f146a4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540161401
X-GitHub-Login: infinisil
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

Why is this commented out?
