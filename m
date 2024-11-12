From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Tue, 12 Nov 2024 17:20:25 +0000
Message-ID: <354874.rc1838496394@nixpkgs.nixlore.dev>
In-Reply-To: <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1838496394
X-GitHub-Login: hsjobeki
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

Maybe some test for conflicting bottom keys ? What would be the desired behavior?

```suggestion
flattenAttrs {
        a.foo = "A";
        b.foo = "B";
      };
```
