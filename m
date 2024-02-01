From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 01 Feb 2024 06:22:53 +0000
Message-ID: <284551.rc1473846226@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.22d7f146a4b1@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.22d7f146a4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1473846226
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
> @@ -0,0 +1,113 @@
> [...]
> +    intStrings.hello.right = "hello world";
> +    nested.right.left = "not a number";
> +    merged.negative.nay = false;
> +    merged.positive.yay = 100;
> +    merged.extensi-foo.extensible = "foo";
> +    merged.extensi-bar.extensible = "bar";
> +    okChecks =
> +      assert config.intStrings.hello.right == "hello world";

Should these maybe assert over the whole value of the attrset, i.e. `assert config.intStrings.hello == { right = "hello world"; }`?
