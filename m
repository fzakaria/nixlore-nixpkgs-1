From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fromHexString
Date: Mon, 13 Nov 2023 01:39:34 +0000
Message-ID: <266705.rc1390550951@nixpkgs.nixlore.dev>
In-Reply-To: <266705.patch.c9b2ebf3f4b6@nixpkgs.nixlore.dev>
References: <266705@nixpkgs.nixlore.dev> <266705.patch.c9b2ebf3f4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266705#discussion_r1390550951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -159,6 +159,16 @@ runTests {
> [...]
> +    expr = fromHexString "FF";
> +    expected = 255;
> +  };
> +
> +  testFromHexStringSecondExample = {
> +    expr = fromHexString (builtins.hashString "sha256" "test");
> +    expected = 9223372036854775807;
> +  };

This test will run into the length limit, needs some trimming :)
