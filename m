From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 19 Dec 2023 01:29:41 +0000
Message-ID: <270537.rc1430808206@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1430808206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1988,4 +1988,37 @@ runTests {
> [...]
> +    };
> +  };
> +
> +  # Check that `packagesFromDirectoryRecursive` can process a directory with a
> +  # top-level `package.nix` file into a single package.
> +  testPackagesFromDirectoryRecursiveTopLevelPackageNix = {
> +    expr = packagesFromDirectoryRecursive {
> +      callPackage = path: overrides: import path overrides;

Since the overrides are always empty for now, you could also do

```suggestion
      callPackage = path: overrides: import path;
```

Not a blocker though.
