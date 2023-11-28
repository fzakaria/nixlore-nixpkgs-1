From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 22:28:44 +0000
Message-ID: <270696.rc1408495764@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.a772f1b8c153@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.a772f1b8c153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1408495764
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -149,7 +149,17 @@ rec {
> [...]
>    */
> -  callPackageWith = autoArgs: fn: args:
> +  callPackageWith =
> +    # Extra arguments that should be passed to all packages.
> +    # This is usually set to `pkgs` itself so that package names can be used as
> +    # function arguments.
> +    autoArgs:
> +    # A function that produces a package, or a path to a file containing such a function.

```suggestion
    # A function that takes an attribute set, or a path to a file containing such a function.
```

Packages are entirely irrelevant here.
