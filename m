From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 22:45:24 +0000
Message-ID: <311459.rc1693660500@nixpkgs.nixlore.dev>
In-Reply-To: <311459.patch.b5dc82844f7d@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev> <311459.patch.b5dc82844f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1693660500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/options-doc.nix b/doc/doc-support/options-doc.nix
> @@ -0,0 +1,28 @@
> [...]
> +      declStr = toString decl;
> +      subpath = lib.removePrefix "/" (lib.removePrefix root declStr);
> +    in
> +    assert lib.hasPrefix root declStr;
> +    {
> +      url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}";
> +      name = subpath;
> +    };

I noticed you changed this to an `assert` when it was this before: https://github.com/NixOS/nixpkgs/blob/6a037089e1d7f14ac4b1d0f560a45d01b7fd0f8e/doc/default.nix#L89-L93

Notably I'd expect this to break manual rendering when building non-Nixpkgs modules using [`documentation.nixos.includeAllModules`](https://search.nixos.org/options?channel=24.05&show=documentation.nixos.includeAllModules&from=0&size=50&sort=relevance&type=packages&query=AllModules)
