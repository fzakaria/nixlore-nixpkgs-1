From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Thu, 14 Nov 2024 02:30:29 +0000
Message-ID: <354874.rc1841478330@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838496394@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838496394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1841478330
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -894,6 +895,43 @@ runTests {
> [...]
> +    };
> +  };
> +
> +  testFlattenAttrsEmptyAttrs = {
> +    expr = flattenAttrs { };
> +    expected = { };
> +  };
> +

This is a good mention. This was mentioned in *Points of Consideration*. Seeing as the function itself needs some reimplementation, and even potentially some branching into some other function variations, I'll rework the test cases once that is done first. I will revisit this.
