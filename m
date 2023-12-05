From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 00:38:12 +0000
Message-ID: <270537.rc1414699234@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414699234
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +166,162 @@ in
> [...]
> +    Type:
> +      packagesFromDirectory :: (Path -> AttrSet -> Package) -> Path -> AttrSet
> +  */
> +  packagesFromDirectory =
> +    # `pkgs.callPackage`
> +    callPackage:
> +    # The directory to read package files from
> +    directory:

The main thing I'll suggest is to make this take an attribute set instead of position arguments:

```lib
{ callPackage, directory }:
```

… that way if we need to add new optional arguments (with sensible defaults) we don't have to break backwards-compatibility.  This would also be consistent with how `pkgs.haskell.lib.packagesFromDirectory` works (it also takes an attribute set)
