From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Fri, 22 Nov 2024 19:59:13 +0000
Message-ID: <357681.c2494696541@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2494696541
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this is a useful thing to have.
However: What about a scenario with multiple potentially null values? Might it make sense to also expose something like the following?
```nix
first_non_null = builtins.foldl' either null;
```

It'd operate on a list:
```nix
nix-repl> first_non_null [ null null 5 null "test" null 7]
5
nix-repl> first_non_null [ true null null 5 null "test" null 7]
true
nix-repl>
```

If we have `either`, this is trivial to build. But it'd feel right to have a "multi-fallback" too if we have a pairwise fallback.
Note this is not immediately equivalent to filtering for non-null and taking the first element. Taking the first element would fail to eval if no elements are non-null, while this would return null at the very end.
