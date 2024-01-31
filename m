From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 16:15:01 +0000
Message-ID: <278454.rc1473094638@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1473094638
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    python-slugify
> +    pyyaml
> +    rapidfuzz
> +    recipe-scrapers
> +    sqlalchemy
> +    tzdata
> +    uvicorn
> +  ];

From what I've seen, the usual way to go about overriding some of the python packages for a `buildPythonPackage` is to use `packageOverrides`, see [`tandoor-recipes`](https://github.com/NixOS/nixpkgs/blob/f4a8d6d5324c327dcc2d863eb7f3cc06ad630df4/pkgs/applications/misc/tandoor-recipes/default.nix#L8) for example.

So something like the following should work:

```nix
  python = python3.override {
    packageOverrides = self: super: {
      pydantic = self.pydantic_1;
    };
  };
```

And do `passthru = { inherit python; };` as well.
