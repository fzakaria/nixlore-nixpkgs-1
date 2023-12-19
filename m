From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 19 Dec 2023 01:16:05 +0000
Message-ID: <270537.rc1430801390@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1430801390
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +165,147 @@ in
> [...]
> +        - The attribute value is `callPackage <file path> { }`
> +      - Other files are ignored.
> +      - Directories are turned into an attribute where:
> +        - The attribute name is the name of the directory
> +        - The attribute value is the result of calling
> +          `packagesFromDirectoryRecursive { ... }` on the directory.
> +
> +        As a result, empty directories (or directories with no `.nix` files)

Was a bit unclear what "or" means here. How about
```suggestion
        As a result, directories with no `.nix` files (including empty directories)
```
