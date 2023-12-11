From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 00:14:47 +0000
Message-ID: <270537.rc1421847207@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421847207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +  packagesFromDirectory =
> +    # Options.
> +    {
> +      # `pkgs.callPackage`
> +      #
> +      # Type:
> +      #   (Path | AttrSet -> a) -> AttrSet -> a
> +      callPackage

It's not possible to use an attribute set as the first argument of `callPackage` here. Furthermore it's not possible to customise the second argument, it's always `{}`. Also, this function doesn't necessarily have to return packages, though I guess considering that it uses `package.nix` files it wouldn't make sense not to. So I think this should be something like this instead:

```suggestion
      /*
        The function to turn a file into a package.
        
        Type:
          Path -> a
      */
      packageFromFile
```
