From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 00:07:11 +0000
Message-ID: <270537.rc1421845748@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421845748
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +    ```
> +
> +    In particular:
> +    - `.nix` files are returned with the `.nix` extension removed.
> +    - Other files are ignored.
> +    - If a directory contains a `package.nix`, the directory name is used as
> +      the package name.
> +    - Otherwise, directories are recursively traversed.

This is a bit unclear, how about
```suggestion
    In particular:
    - For files:
      - If a file name has the `.nix` extension, it is turned into attribute where:
        - The attribute name is the file name without the `.nix` extension
        - The attribute value is `callPackage <file path> { }`
      - Other files are ignored.
    - For directories:
      - If a directory contains a `package.nix` file, it is turned into an attribute where:
        - The attribute name is the name of the directory
        - The attribute value is `callPackage <dir path>/package.nix { }`
      - Other directories are recursively called with `packagesFromDirectory` with the same `callPackage` argument.
```
