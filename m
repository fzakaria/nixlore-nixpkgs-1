From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Wed, 13 Dec 2023 19:32:15 +0000
Message-ID: <270537.rc1425797615@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421847207@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421847207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1425797615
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

> But also I could see adding another argument to provide overrides

A major reason to use a directory structure to manage packages is exactly to avoid having such central locations prone to conflicts and confusion. If we ever have a solution for this in `pkgs/by-name`, it would be something like `args.nix` next to `package.nix`.

I guess to make that work in the future, it should be this instead:
```
packageFromPath :: Path -> a
```

> Just about everyone will want to use `callPackage` here, I don't think users should have to write a `path: pkgs.callPackage path {}` wrapper to use this.

This is good evidence that the `callPackage` pattern doesn't really work well for such an auto-called directory. I don't think we should sacrifice the function interface for that. In particular, this would be fixed by just providing a `pkgs.packageFromPath`, ideally integrated with `makeScope`.
